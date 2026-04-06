/**
 * whisper_dart_bridge.cpp
 *
 * Thin C wrapper over whisper.cpp for Dart FFI.
 * Exposes the interface defined in whisper_dart_bridge.h.
 *
 * whisper.cpp timestamps are in centiseconds (1/100 s).
 * We convert to milliseconds (×10) before returning.
 */

#include "whisper_dart_bridge.h"
#include "whisper.h"

#include <cstring>
#include <cstdlib>
#include <cstdio>
#include <string>
#include <vector>

static thread_local std::string g_last_error;

struct WhisperHandle {
    whisper_context* ctx = nullptr;
};

extern "C" {

WhisperHandle* whisper_dart_init(const char* model_path, int n_threads) {
    whisper_context_params cparams = whisper_context_default_params();
    // gpu_device = -1 means auto-select (Metal on Apple, CUDA if available).
    // For CPU-only builds this is ignored.

    whisper_context* ctx = whisper_init_from_file_with_params(model_path, cparams);
    if (!ctx) {
        g_last_error = std::string("Failed to load whisper model: ") + model_path;
        return nullptr;
    }

    WhisperHandle* handle = new WhisperHandle{ctx};
    g_last_error.clear();
    return handle;
}

int whisper_dart_transcribe(
    WhisperHandle*  handle,
    const float*    pcm_data,
    int             n_samples,
    WhisperParams   params,
    WhisperResult*  out
) {
    if (!handle || !handle->ctx) {
        g_last_error = "Invalid whisper handle";
        return -1;
    }
    if (!out) {
        g_last_error = "out pointer is null";
        return -1;
    }

    whisper_full_params wparams =
        whisper_full_default_params(WHISPER_SAMPLING_GREEDY);

    wparams.n_threads        = params.n_threads > 0 ? params.n_threads : 4;
    wparams.translate        = params.translate != 0;
    wparams.token_timestamps = params.word_timestamps != 0;
    wparams.language         = (params.language && params.language[0] != '\0')
                                   ? params.language
                                   : "auto";
    wparams.print_realtime   = false;
    wparams.print_progress   = false;
    wparams.print_timestamps = false;

    if (whisper_full(handle->ctx, wparams, pcm_data, n_samples) != 0) {
        g_last_error = "whisper_full() failed";
        return -1;
    }

    // ── Collect results ──────────────────────────────────────────────────────
    const int n_seg = whisper_full_n_segments(handle->ctx);

    // Build concatenated transcript.
    std::string full_text;
    for (int i = 0; i < n_seg; ++i) {
        const char* seg_text = whisper_full_get_segment_text(handle->ctx, i);
        if (seg_text) full_text += seg_text;
    }

    // Allocate segments array.
    WhisperSegment* segments = nullptr;
    if (n_seg > 0) {
        segments = static_cast<WhisperSegment*>(
            std::malloc(static_cast<size_t>(n_seg) * sizeof(WhisperSegment)));
        if (!segments) {
            g_last_error = "malloc failed for segments";
            return -1;
        }
        for (int i = 0; i < n_seg; ++i) {
            const char* seg_text = whisper_full_get_segment_text(handle->ctx, i);
            // Duplicate segment text into heap-allocated storage.
            segments[i].text = seg_text
                ? strdup(seg_text)
                : strdup("");
            // whisper t0/t1 are in centiseconds; convert to ms (×10).
            segments[i].t0_ms = whisper_full_get_segment_t0(handle->ctx, i) * 10;
            segments[i].t1_ms = whisper_full_get_segment_t1(handle->ctx, i) * 10;
            // Whisper doesn't expose per-segment confidence directly in this
            // version; set a fixed placeholder of 0.9.
            segments[i].confidence = 0.9f;
        }
    }

    out->transcript = strdup(full_text.c_str());
    out->segments   = segments;
    out->n_segments = n_seg;

    g_last_error.clear();
    return 0;
}

void whisper_dart_free_result(WhisperResult* result) {
    if (!result) return;
    if (result->transcript) {
        std::free(result->transcript);
        result->transcript = nullptr;
    }
    if (result->segments) {
        for (int i = 0; i < result->n_segments; ++i) {
            if (result->segments[i].text) {
                std::free(const_cast<char*>(result->segments[i].text));
            }
        }
        std::free(result->segments);
        result->segments   = nullptr;
        result->n_segments = 0;
    }
}

void whisper_dart_free(WhisperHandle* handle) {
    if (!handle) return;
    if (handle->ctx) whisper_free(handle->ctx);
    delete handle;
}

const char* whisper_dart_get_error(void) {
    return g_last_error.empty() ? nullptr : g_last_error.c_str();
}

} // extern "C"
