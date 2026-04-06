/**
 * whisper_dart_bridge.h
 *
 * Thin C API over whisper.cpp for Dart FFI.
 * whisper.cpp submodule: packages/whisper_flutter/src/whisper.cpp/
 */

#pragma once
#include <stdint.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct WhisperHandle WhisperHandle;

typedef struct {
    const char* language;     /** ISO 639-1 code, e.g. "en", "es". NULL = auto-detect. */
    int         n_threads;    /** CPU threads (0 = auto) */
    int         translate;    /** 1 = translate to English, 0 = transcribe in source */
    int         word_timestamps; /** 1 = include word-level timestamps in output */
} WhisperParams;

typedef struct {
    const char* text;
    int64_t     t0_ms;   /** Start time in milliseconds */
    int64_t     t1_ms;   /** End time in milliseconds */
    float       confidence; /** Segment log-probability approximation (0–1) */
} WhisperSegment;

typedef struct {
    char*           transcript; /** Full transcript (heap-allocated, free with whisper_dart_free_result) */
    WhisperSegment* segments;
    int             n_segments;
} WhisperResult;

/**
 * Loads a ggml model file (.bin).
 * Returns NULL on failure.
 */
WhisperHandle* whisper_dart_init(const char* model_path, int n_threads);

/**
 * Transcribes PCM audio (Float32, 16 kHz, mono).
 * @param pcm_data   Pointer to float array.
 * @param n_samples  Number of samples.
 * @param params     Transcription parameters.
 * @param out        Output struct (filled by this function).
 * @return           0 on success, non-zero on error.
 */
int whisper_dart_transcribe(
    WhisperHandle*     handle,
    const float*       pcm_data,
    int                n_samples,
    WhisperParams      params,
    WhisperResult*     out
);

/** Frees the strings inside a WhisperResult (not the struct itself). */
void whisper_dart_free_result(WhisperResult* result);

/** Frees a WhisperHandle. */
void whisper_dart_free(WhisperHandle* handle);

const char* whisper_dart_get_error(void);

#ifdef __cplusplus
}
#endif
