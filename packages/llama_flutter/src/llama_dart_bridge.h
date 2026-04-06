/**
 * llama_dart_bridge.h
 *
 * Thin C API over llama.cpp for Dart FFI.
 * All functions use extern "C" linkage to avoid C++ name mangling.
 *
 * Build: this file is compiled as part of the CMakeLists.txt in each
 * platform-specific directory (android/, ios/, windows/, macos/, linux/).
 *
 * llama.cpp is included as a git submodule at:
 *   packages/llama_flutter/src/llama.cpp/
 *
 * Pin the submodule to a specific commit SHA before each release.
 */

#pragma once
#include <stdint.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

/** Opaque handle to a loaded model + context. */
typedef struct LlamaHandle LlamaHandle;

/**
 * Callback invoked for each generated token.
 * @param token      Null-terminated UTF-8 token string.
 * @param user_data  Caller-provided pointer (passed through unchanged).
 * @return           Non-zero to stop generation early.
 */
typedef int (*LlamaTokenCallback)(const char* token, void* user_data);

/** Parameters for model initialization. */
typedef struct {
    int   n_ctx;          /** Context window size (default: 4096) */
    int   n_gpu_layers;   /** Layers to offload to GPU (0 = CPU only) */
    int   n_threads;      /** CPU threads (0 = auto-detect) */
    int   seed;           /** RNG seed (-1 = random) */
} LlamaInitParams;

/**
 * Loads a GGUF model from disk.
 * Returns NULL on failure. Call llama_dart_get_error() for details.
 */
LlamaHandle* llama_dart_init(const char* model_path, LlamaInitParams params);

/**
 * Runs inference on [prompt] and invokes [callback] for each token.
 * Blocks until generation is complete or the callback returns non-zero.
 * @return  0 on success, non-zero on error.
 */
int llama_dart_generate(
    LlamaHandle* handle,
    const char*  prompt,
    int          max_tokens,
    LlamaTokenCallback callback,
    void*        user_data
);

/** Frees all resources associated with [handle]. */
void llama_dart_free(LlamaHandle* handle);

/**
 * Returns the last error message, or NULL if no error.
 * The returned string is valid until the next llama_dart_* call.
 */
const char* llama_dart_get_error(void);

/** Returns 1 if Metal (iOS/macOS) is available and being used. */
int llama_dart_metal_enabled(void);

#ifdef __cplusplus
}
#endif
