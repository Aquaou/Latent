// Dart FFI bindings for whisper_dart_bridge.h

import 'dart:ffi';
import 'package:ffi/ffi.dart';

// ── Native structs ────────────────────────────────────────────────────────────

final class WhisperHandle extends Opaque {}

final class WhisperParamsNative extends Struct {
  external Pointer<Char> language;

  @Int32()
  external int n_threads;

  @Int32()
  external int translate;

  @Int32()
  external int word_timestamps;
}

final class WhisperSegmentNative extends Struct {
  external Pointer<Char> text;

  @Int64()
  external int t0_ms;

  @Int64()
  external int t1_ms;

  @Float()
  external double confidence;
}

final class WhisperResultNative extends Struct {
  external Pointer<Char> transcript;
  external Pointer<WhisperSegmentNative> segments;

  @Int32()
  external int n_segments;
}

// ── Native function typedefs ──────────────────────────────────────────────────

typedef _WhisperDartInitNative = Pointer<WhisperHandle> Function(
    Pointer<Char> modelPath, Int32 nThreads);
typedef _WhisperDartInit = Pointer<WhisperHandle> Function(
    Pointer<Char> modelPath, int nThreads);

typedef _WhisperDartTranscribeNative = Int32 Function(
    Pointer<WhisperHandle> handle,
    Pointer<Float> pcmData,
    Int32 nSamples,
    WhisperParamsNative params,
    Pointer<WhisperResultNative> out);
typedef _WhisperDartTranscribe = int Function(
    Pointer<WhisperHandle> handle,
    Pointer<Float> pcmData,
    int nSamples,
    WhisperParamsNative params,
    Pointer<WhisperResultNative> out);

typedef _WhisperDartFreeResultNative = Void Function(
    Pointer<WhisperResultNative> result);
typedef _WhisperDartFreeResult = void Function(
    Pointer<WhisperResultNative> result);

typedef _WhisperDartFreeNative = Void Function(Pointer<WhisperHandle> handle);
typedef _WhisperDartFree = void Function(Pointer<WhisperHandle> handle);

typedef _WhisperDartGetErrorNative = Pointer<Char> Function();
typedef _WhisperDartGetError = Pointer<Char> Function();

// ── Bindings class ────────────────────────────────────────────────────────────

class WhisperBindings {
  WhisperBindings(DynamicLibrary lib)
      : whisper_dart_init =
            lib.lookupFunction<_WhisperDartInitNative, _WhisperDartInit>(
                'whisper_dart_init'),
        whisper_dart_transcribe = lib.lookupFunction<
                _WhisperDartTranscribeNative, _WhisperDartTranscribe>(
            'whisper_dart_transcribe'),
        whisper_dart_free_result = lib.lookupFunction<
                _WhisperDartFreeResultNative, _WhisperDartFreeResult>(
            'whisper_dart_free_result'),
        whisper_dart_free =
            lib.lookupFunction<_WhisperDartFreeNative, _WhisperDartFree>(
                'whisper_dart_free'),
        whisper_dart_get_error = lib.lookupFunction<
                _WhisperDartGetErrorNative, _WhisperDartGetError>(
            'whisper_dart_get_error');

  final _WhisperDartInit whisper_dart_init;
  final _WhisperDartTranscribe whisper_dart_transcribe;
  final _WhisperDartFreeResult whisper_dart_free_result;
  final _WhisperDartFree whisper_dart_free;
  final _WhisperDartGetError whisper_dart_get_error;
}
