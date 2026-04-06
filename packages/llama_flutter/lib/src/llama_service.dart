import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:domain/domain.dart';
import 'package:ffi/ffi.dart';
import 'package:path/path.dart' as p;

import 'llama_bindings.dart';

/// High-level service wrapping the llama.cpp FFI bindings.
/// Implements [ILlamaService] from the domain package.
///
/// Inference runs in a dedicated [Isolate] to avoid blocking the UI thread.
class LlamaService implements ILlamaService {
  LlamaService();

  LlamaBindings? _bindings;
  Pointer<LlamaHandle>? _handle;
  bool _modelLoaded = false;
  String? _loadedModelPath;

  @override
  bool get isModelLoaded => _modelLoaded;

  @override
  Future<void> loadModel(String modelPath) async {
    if (!File(modelPath).existsSync()) {
      throw LlamaModelNotFoundException(modelPath);
    }
    if (_modelLoaded && _loadedModelPath == modelPath) return;

    await dispose(); // Free any previously loaded model.

    _bindings = LlamaBindings(_openLibrary());

    final params = LlamaInitParamsNative(
      n_ctx: 4096,
      n_gpu_layers: _defaultGpuLayers(),
      n_threads: 0, // auto
      seed: -1,
    );

    final pathPtr = modelPath.toNativeUtf8();
    try {
      final handle = _bindings!.llama_dart_init(pathPtr.cast(), params);
      if (handle == nullptr) {
        final errPtr = _bindings!.llama_dart_get_error();
        final err = errPtr == nullptr ? 'Unknown error' : errPtr.cast<Utf8>().toDartString();
        throw LlamaInitException(err);
      }
      _handle = handle;
      _modelLoaded = true;
      _loadedModelPath = modelPath;
    } finally {
      calloc.free(pathPtr);
    }
  }

  /// Generates tokens from [prompt], streaming each token as it is produced.
  ///
  /// Runs in a dedicated [Isolate] — does NOT block the calling isolate.
  @override
  Stream<String> generateTokens(String prompt, {int maxTokens = 512}) {
    if (!_modelLoaded || _handle == null) {
      return Stream.error(const LlamaNotLoadedException());
    }

    final controller = StreamController<String>();
    _runInferenceIsolate(
      prompt: prompt,
      maxTokens: maxTokens,
      onToken: (t) => controller.add(t),
      onDone: () => controller.close(),
      onError: (e) => controller.addError(e),
    );
    return controller.stream;
  }

  Future<void> _runInferenceIsolate({
    required String prompt,
    required int maxTokens,
    required void Function(String) onToken,
    required void Function() onDone,
    required void Function(Object) onError,
  }) async {
    final receivePort = ReceivePort();

    await Isolate.spawn(
      _inferenceIsolateEntry,
      _InferenceRequest(
        sendPort: receivePort.sendPort,
        libraryPath: _libraryPath(),
        handleAddress: _handle!.address,
        prompt: prompt,
        maxTokens: maxTokens,
      ),
    );

    receivePort.listen((message) {
      if (message is _TokenMessage) {
        onToken(message.token);
      } else if (message is _DoneMessage) {
        onDone();
        receivePort.close();
      } else if (message is _ErrorMessage) {
        onError(Exception(message.error));
        receivePort.close();
      }
    });
  }

  @override
  Future<void> dispose() async {
    if (_handle != null && _bindings != null) {
      _bindings!.llama_dart_free(_handle!);
      _handle = null;
    }
    _bindings = null;
    _modelLoaded = false;
    _loadedModelPath = null;
  }

  // ---------------------------------------------------------------------------

  static DynamicLibrary _openLibrary() {
    if (Platform.isAndroid) return DynamicLibrary.open('libllama_flutter.so');
    if (Platform.isIOS) return DynamicLibrary.process();
    if (Platform.isMacOS) return DynamicLibrary.process();
    if (Platform.isWindows) {
      final exeDir = p.dirname(Platform.resolvedExecutable);
      return DynamicLibrary.open(p.join(exeDir, 'llama_flutter.dll'));
    }
    if (Platform.isLinux) return DynamicLibrary.open('libllama_flutter.so');
    throw UnsupportedError('Unsupported platform: ${Platform.operatingSystem}');
  }

  static String _libraryPath() {
    if (Platform.isAndroid) return 'libllama_flutter.so';
    if (Platform.isIOS || Platform.isMacOS) return 'self'; // process
    if (Platform.isWindows) {
      final exeDir = p.dirname(Platform.resolvedExecutable);
      return p.join(exeDir, 'llama_flutter.dll');
    }
    return 'libllama_flutter.so';
  }

  static int _defaultGpuLayers() {
    if (Platform.isIOS || Platform.isMacOS) return 99; // Full Metal offload
    if (Platform.isAndroid) return 32; // Conservative for mid-range GPUs
    return 0; // CPU default for Windows/Linux (user can override in settings)
  }
}

// ── Isolate communication types ─────────────────────────────────────────────

class _InferenceRequest {
  const _InferenceRequest({
    required this.sendPort,
    required this.libraryPath,
    required this.handleAddress,
    required this.prompt,
    required this.maxTokens,
  });

  final SendPort sendPort;
  final String libraryPath;
  final int handleAddress;
  final String prompt;
  final int maxTokens;
}

class _TokenMessage {
  const _TokenMessage(this.token);
  final String token;
}

class _DoneMessage {
  const _DoneMessage();
}

class _ErrorMessage {
  const _ErrorMessage(this.error);
  final String error;
}

// Top-level function required for Isolate.spawn.
void _inferenceIsolateEntry(_InferenceRequest request) {
  try {
    final lib = request.libraryPath == 'self'
        ? DynamicLibrary.process()
        : DynamicLibrary.open(request.libraryPath);

    final bindings = LlamaBindings(lib);
    final handle = Pointer<LlamaHandle>.fromAddress(request.handleAddress);

    final promptPtr = request.prompt.toNativeUtf8();
    try {
      // NativeCallable.isolateLocal: called synchronously from native code on
      // this isolate's thread, so it can return a non-void value back to C.
      // (NativeCallable.listener is async and only supports void returns.)
      final callable = NativeCallable<
          Int32 Function(Pointer<Char>, Pointer<Void>)>.isolateLocal(
        (Pointer<Char> tokenPtr, Pointer<Void> _) {
          final token = tokenPtr.cast<Utf8>().toDartString();
          request.sendPort.send(_TokenMessage(token));
          return 0; // 0 = continue generation; non-zero = stop
        },
      );

      bindings.llama_dart_generate(
        handle,
        promptPtr.cast(),
        request.maxTokens,
        callable.nativeFunction,
        nullptr,
      );

      callable.close();
      request.sendPort.send(const _DoneMessage());
    } finally {
      calloc.free(promptPtr);
    }
  } catch (e) {
    request.sendPort.send(_ErrorMessage(e.toString()));
  }
}

// ── Exceptions ───────────────────────────────────────────────────────────────

class LlamaModelNotFoundException implements Exception {
  const LlamaModelNotFoundException(this.path);
  final String path;

  @override
  String toString() =>
      'LlamaModelNotFoundException: model not found at $path. '
      'Please download the model from the Settings screen.';
}

class LlamaInitException implements Exception {
  const LlamaInitException(this.message);
  final String message;

  @override
  String toString() => 'LlamaInitException: $message';
}

class LlamaNotLoadedException implements Exception {
  const LlamaNotLoadedException();

  @override
  String toString() =>
      'LlamaNotLoadedException: call loadModel() before generateTokens().';
}
