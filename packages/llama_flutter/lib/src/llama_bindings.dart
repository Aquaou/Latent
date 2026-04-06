// AUTO-GENERATED STYLE — manually written FFI bindings for llama_dart_bridge.h
// If you update llama_dart_bridge.h, update these bindings accordingly.

import 'dart:ffi';
import 'package:ffi/ffi.dart';

// ── Native struct mirrors ────────────────────────────────────────────────────

final class LlamaHandle extends Opaque {}

final class LlamaInitParamsNative extends Struct {
  @Int32()
  external int n_ctx;

  @Int32()
  external int n_gpu_layers;

  @Int32()
  external int n_threads;

  @Int32()
  external int seed;

  factory LlamaInitParamsNative({
    int n_ctx = 4096,
    int n_gpu_layers = 0,
    int n_threads = 0,
    int seed = -1,
  }) {
    final p = calloc<LlamaInitParamsNative>();
    p.ref
      ..n_ctx = n_ctx
      ..n_gpu_layers = n_gpu_layers
      ..n_threads = n_threads
      ..seed = seed;
    // Note: caller is responsible for freeing with calloc.free(p).
    return p.ref;
  }
}

// ── Native function type definitions ────────────────────────────────────────

typedef _LlamaDartInitNative = Pointer<LlamaHandle> Function(
    Pointer<Char> modelPath, LlamaInitParamsNative params);
typedef _LlamaDartInit = Pointer<LlamaHandle> Function(
    Pointer<Char> modelPath, LlamaInitParamsNative params);

typedef _LlamaDartGenerateNative = Int32 Function(
    Pointer<LlamaHandle> handle,
    Pointer<Char> prompt,
    Int32 maxTokens,
    Pointer<NativeFunction<Int32 Function(Pointer<Char>, Pointer<Void>)>> callback,
    Pointer<Void> userData);
typedef _LlamaDartGenerate = int Function(
    Pointer<LlamaHandle> handle,
    Pointer<Char> prompt,
    int maxTokens,
    Pointer<NativeFunction<Int32 Function(Pointer<Char>, Pointer<Void>)>> callback,
    Pointer<Void> userData);

typedef _LlamaDartFreeNative = Void Function(Pointer<LlamaHandle> handle);
typedef _LlamaDartFree = void Function(Pointer<LlamaHandle> handle);

typedef _LlamaDartGetErrorNative = Pointer<Char> Function();
typedef _LlamaDartGetError = Pointer<Char> Function();

typedef _LlamaDartMetalEnabledNative = Int32 Function();
typedef _LlamaDartMetalEnabled = int Function();

// ── Bindings class ───────────────────────────────────────────────────────────

class LlamaBindings {
  LlamaBindings(DynamicLibrary lib)
      : llama_dart_init = lib
            .lookupFunction<_LlamaDartInitNative, _LlamaDartInit>(
                'llama_dart_init'),
        llama_dart_generate = lib
            .lookupFunction<_LlamaDartGenerateNative, _LlamaDartGenerate>(
                'llama_dart_generate'),
        llama_dart_free = lib
            .lookupFunction<_LlamaDartFreeNative, _LlamaDartFree>(
                'llama_dart_free'),
        llama_dart_get_error = lib
            .lookupFunction<_LlamaDartGetErrorNative, _LlamaDartGetError>(
                'llama_dart_get_error'),
        llama_dart_metal_enabled = lib
            .lookupFunction<_LlamaDartMetalEnabledNative,
                _LlamaDartMetalEnabled>('llama_dart_metal_enabled');

  final _LlamaDartInit llama_dart_init;
  final _LlamaDartGenerate llama_dart_generate;
  final _LlamaDartFree llama_dart_free;
  final _LlamaDartGetError llama_dart_get_error;
  final _LlamaDartMetalEnabled llama_dart_metal_enabled;
}
