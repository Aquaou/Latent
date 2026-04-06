/**
 * llama_dart_bridge.cpp
 *
 * Thin C wrapper over llama.cpp for Dart FFI.
 * Compatible with the llama.cpp version pinned in this submodule
 * (legacy sampling API: llama_sample_top_k / llama_sample_token).
 *
 * Memory rules:
 *   llama_dart_init  → allocates LlamaHandle; caller owns it.
 *   llama_dart_free  → frees the handle; do not use afterwards.
 */

#include "llama_dart_bridge.h"
#include "llama.h"

#include <cstring>
#include <cstdio>
#include <string>
#include <vector>

static thread_local std::string g_last_error;

struct LlamaHandle {
    llama_model*   model = nullptr;
    llama_context* ctx   = nullptr;
};

static void set_error(const std::string& msg) {
    g_last_error = msg;
}

extern "C" {

LlamaHandle* llama_dart_init(const char* model_path, LlamaInitParams params) {
    llama_backend_init();

    llama_model_params model_params = llama_model_default_params();
    model_params.n_gpu_layers = params.n_gpu_layers;

    // API in this version: llama_load_model_from_file
    llama_model* model = llama_load_model_from_file(model_path, model_params);
    if (!model) {
        set_error(std::string("Failed to load model: ") + model_path);
        return nullptr;
    }

    llama_context_params ctx_params = llama_context_default_params();
    ctx_params.n_ctx     = params.n_ctx > 0 ? static_cast<uint32_t>(params.n_ctx) : 4096u;
    ctx_params.n_threads = params.n_threads > 0 ? static_cast<uint32_t>(params.n_threads) : 4u;
    ctx_params.seed      = params.seed >= 0 ? static_cast<uint32_t>(params.seed)
                                             : LLAMA_DEFAULT_SEED;

    llama_context* ctx = llama_new_context_with_model(model, ctx_params);
    if (!ctx) {
        set_error("Failed to create llama context");
        llama_free_model(model);
        return nullptr;
    }

    LlamaHandle* handle = new LlamaHandle{model, ctx};
    g_last_error.clear();
    return handle;
}

int llama_dart_generate(
    LlamaHandle*       handle,
    const char*        prompt,
    int                max_tokens,
    LlamaTokenCallback callback,
    void*              user_data
) {
    if (!handle || !handle->ctx) {
        set_error("Invalid handle");
        return -1;
    }

    llama_context* ctx   = handle->ctx;
    llama_model*   model = handle->model;

    // ── Tokenise prompt ──────────────────────────────────────────────────────
    // First call: get required buffer size (returns negative count).
    const int n_prompt_tokens = -llama_tokenize(
        model, prompt, static_cast<int32_t>(strlen(prompt)),
        nullptr, 0, /*add_bos=*/true, /*special=*/true);

    if (n_prompt_tokens <= 0) {
        set_error("llama_tokenize returned 0 or error");
        return -1;
    }

    std::vector<llama_token> tokens(static_cast<size_t>(n_prompt_tokens));
    llama_tokenize(
        model, prompt, static_cast<int32_t>(strlen(prompt)),
        tokens.data(), n_prompt_tokens, true, true);

    // ── Evaluate prompt batch ────────────────────────────────────────────────
    llama_batch batch = llama_batch_get_one(tokens.data(),
                                            static_cast<int32_t>(tokens.size()),
                                            /*pos0=*/0, /*seq_id=*/0);
    if (llama_decode(ctx, batch) != 0) {
        set_error("llama_decode failed during prompt evaluation");
        return -1;
    }

    // ── Generate tokens ──────────────────────────────────────────────────────
    const int32_t n_vocab = llama_n_vocab(model);
    char piece_buf[256];

    for (int i = 0; i < max_tokens; ++i) {
        // Build candidates array from logits.
        float* logits = llama_get_logits(ctx);
        std::vector<llama_token_data> candidates_data;
        candidates_data.reserve(static_cast<size_t>(n_vocab));
        for (llama_token token_id = 0; token_id < n_vocab; ++token_id) {
            candidates_data.push_back({token_id, logits[token_id], 0.0f});
        }
        llama_token_data_array candidates{
            candidates_data.data(),
            candidates_data.size(),
            /*sorted=*/false
        };

        // Apply top-k (40), top-p (0.9), temperature (0.8).
        llama_sample_top_k(ctx, &candidates, 40, 1);
        llama_sample_top_p(ctx, &candidates, 0.9f, 1);
        llama_sample_temp(ctx, &candidates, 0.8f);
        llama_token token_id = llama_sample_token(ctx, &candidates);

        // Stop on end-of-generation token.
        if (llama_token_is_eog(model, token_id)) {
            break;
        }

        // Convert token to UTF-8 text piece.
        int n = llama_token_to_piece(
            model, token_id,
            piece_buf, static_cast<int32_t>(sizeof(piece_buf) - 1),
            /*lstrip=*/0, /*special=*/true);
        if (n <= 0) break;
        piece_buf[n] = '\0';

        if (callback && callback(piece_buf, user_data) != 0) {
            break; // Dart requested early stop.
        }

        // Advance context by one token.
        batch = llama_batch_get_one(&token_id, 1, /*pos0=*/n_prompt_tokens + i,
                                    /*seq_id=*/0);
        if (llama_decode(ctx, batch) != 0) {
            set_error("llama_decode failed during generation");
            return -1;
        }
    }

    llama_kv_cache_clear(ctx);
    g_last_error.clear();
    return 0;
}

void llama_dart_free(LlamaHandle* handle) {
    if (!handle) return;
    if (handle->ctx)   llama_free(handle->ctx);
    if (handle->model) llama_free_model(handle->model);
    delete handle;
    llama_backend_free();
}

const char* llama_dart_get_error(void) {
    return g_last_error.empty() ? nullptr : g_last_error.c_str();
}

int llama_dart_metal_enabled(void) {
#if defined(GGML_USE_METAL)
    return 1;
#else
    return 0;
#endif
}

} // extern "C"
