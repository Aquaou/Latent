import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:domain/domain.dart';
import 'package:ffi/ffi.dart';

import 'whisper_bindings.dart';

/// High-level service wrapping the whisper.cpp FFI bindings.
/// Implements [IWhisperService] from the domain package.
///
/// Transcription runs in a dedicated [Isolate] to avoid blocking the UI.
class WhisperService implements IWhisperService {
  WhisperService();

  WhisperBindings? _bindings;
  Pointer<WhisperHandle>? _handle;
  bool _modelLoaded = false;

  @override
  bool get isModelLoaded => _modelLoaded;

  @override
  Future<void> loadModel(String modelPath) async {
    if (!File(modelPath).existsSync()) {
      throw Exception(
          'Whisper model not found at $modelPath. Download from Settings.');
    }
    await dispose();

    _bindings = WhisperBindings(_openLibrary());
    final pathPtr = modelPath.toNativeUtf8();
    try {
      final handle = _bindings!.whisper_dart_init(pathPtr.cast(), 0);
      if (handle == nullptr) {
        final errPtr = _bindings!.whisper_dart_get_error();
        final err = errPtr == nullptr
            ? 'Unknown error'
            : errPtr.cast<Utf8>().toDartString();
        throw Exception('WhisperService init failed: $err');
      }
      _handle = handle;
      _modelLoaded = true;
    } finally {
      calloc.free(pathPtr);
    }
  }

  @override
  Future<WhisperResult> transcribe(
    List<double> pcmData, {
    required String languageCode,
  }) async {
    if (!_modelLoaded || _handle == null) {
      throw Exception('Whisper model not loaded. Call loadModel() first.');
    }

    final result = await Isolate.run(() => _transcribeSync(
          libraryPath: _libraryPath(),
          handleAddress: _handle!.address,
          pcmData: Float32List.fromList(pcmData.map((e) => e.toDouble()).toList()),
          languageCode: languageCode,
        ));

    return result;
  }

  @override
  Future<void> dispose() async {
    if (_handle != null && _bindings != null) {
      _bindings!.whisper_dart_free(_handle!);
      _handle = null;
    }
    _bindings = null;
    _modelLoaded = false;
  }

  static DynamicLibrary _openLibrary() {
    if (Platform.isAndroid) return DynamicLibrary.open('libwhisper_flutter.so');
    if (Platform.isIOS) return DynamicLibrary.process();
    if (Platform.isMacOS) return DynamicLibrary.process();
    if (Platform.isWindows) {
      return DynamicLibrary.open('whisper_flutter.dll');
    }
    if (Platform.isLinux) return DynamicLibrary.open('libwhisper_flutter.so');
    throw UnsupportedError(Platform.operatingSystem);
  }

  static String _libraryPath() {
    if (Platform.isAndroid) return 'libwhisper_flutter.so';
    if (Platform.isIOS || Platform.isMacOS) return 'self';
    if (Platform.isWindows) return 'whisper_flutter.dll';
    return 'libwhisper_flutter.so';
  }
}

// Top-level function for Isolate.run — avoids capturing instance state.
WhisperResult _transcribeSync({
  required String libraryPath,
  required int handleAddress,
  required Float32List pcmData,
  required String languageCode,
}) {
  final lib = libraryPath == 'self'
      ? DynamicLibrary.process()
      : DynamicLibrary.open(libraryPath);
  final bindings = WhisperBindings(lib);

  final handle = Pointer<WhisperHandle>.fromAddress(handleAddress);

  // Copy PCM data into native memory.
  final pcmPtr = calloc<Float>(pcmData.length);
  for (int i = 0; i < pcmData.length; i++) {
    pcmPtr[i] = pcmData[i];
  }

  final langPtr = languageCode.toNativeUtf8();
  final paramsNative = calloc<WhisperParamsNative>()
    ..ref.language = langPtr.cast()
    ..ref.n_threads = 0
    ..ref.translate = 0
    ..ref.word_timestamps = 1;

  final resultPtr = calloc<WhisperResultNative>();

  try {
    final rc = bindings.whisper_dart_transcribe(
      handle,
      pcmPtr,
      pcmData.length,
      paramsNative.ref,
      resultPtr,
    );

    if (rc != 0) {
      final errPtr = bindings.whisper_dart_get_error();
      final err = errPtr == nullptr
          ? 'Unknown error'
          : errPtr.cast<Utf8>().toDartString();
      throw Exception('whisper_dart_transcribe failed: $err');
    }

    final transcript = resultPtr.ref.transcript == nullptr
        ? ''
        : resultPtr.ref.transcript.cast<Utf8>().toDartString();

    final segments = <WhisperSegment>[];
    for (int i = 0; i < resultPtr.ref.n_segments; i++) {
      final seg = resultPtr.ref.segments[i];
      segments.add(WhisperSegment(
        text: seg.text == nullptr ? '' : seg.text.cast<Utf8>().toDartString(),
        startMs: seg.t0_ms,
        endMs: seg.t1_ms,
        confidence: seg.confidence.clamp(0.0, 1.0).toDouble(),
      ));
    }

    bindings.whisper_dart_free_result(resultPtr);
    return WhisperResult(transcript: transcript, segments: segments);
  } finally {
    calloc.free(pcmPtr);
    calloc.free(langPtr);
    calloc.free(paramsNative);
    calloc.free(resultPtr);
  }
}
