/**
 * llama_dart_bridge.cpp
 *
 * Thin C wrapper over llama.cpp's C++ API.
 * Exposes the interface defined in llama_dart_bridge.h.
 *
 * This file is intentionally minimal — all model logic stays in llama.cpp.
 * Memory management rules:
 *   - llama_dart_init  → allocates LlamaHandle on the heap, caller owns it.
 *   - llama_dart_free  → frees the handle; caller must not use it afterwards.
 *   - Do NOT call llama.cpp functions with the handle after llama_dart_free.
 *
 * IMPORTANT: This file is compiled for each target platform with the
 * platform-specific CMakeLists.txt. Hardware acceleration flags are
 * set in the CMakeLists, not here:
 *   Android: GGML_VULKAN=ON  (Vulkan compute)
 *   iOS:     GGML_METAL=ON   (Metal)
 *   macOS:   GGML_METAL=ON
 *   Windows: GGML_CUDA=ON (optional), else CPU
 *   Linux:   GGML_CUDA=ON (optional), else CPU
 */

#include "llama_dart_bridge.h"
#include "llama.cpp/include/llama.h"   // llama.cpp public header

#include <string>
#include <cstring>
#include <cstdio>

// Thread-local error storage avoids static mutation in multi-isolate scenarios.
static thread_local std::string g_last_error;

struct LlamaHandle {
    llama_model*   model   = nullptr;
    llama_context* ctx     = nullptr;
    llama_sampler* sampler = nullptr;
};

static void set_error(const std::string& msg) {
    g_last_error = msg;
}

extern "C" {

LlamaHandle* llama_dart_init(const char* model_path, LlamaInitParams params) {
    llama_backend_init();

    llama_model_params model_params = llama_model_default_params();
    model_params.n_gpu_layers = params.n_gpu_layers;

    llama_model* model = llama_model_load_from_file(model_path, model_params);
    if (!model) {
        set_error(std::string("Failed to load model: ") + model_path);
        return nullptr;
    }

    llama_context_params ctx_params = llama_context_default_params();
    ctx_params.n_ctx     = params.n_ctx > 0 ? params.n_ctx : 4096;
    ctx_params.n_threads = params.n_threads > 0 ? params.n_threads : 4;
    ctx_params.seed      = params.seed >= 0 ? params.seed : LLAMA_DEFAULT_SEED;

    llama_context* ctx = llama_new_context_with_model(model, ctx_params);
    if (!ctx) {
        set_error("Failed to create llama context");
        llama_model_free(model);
        return nullptr;
    }

    // Default sampler chain: top-k(40) + top-p(0.9) + temperature(0.8)
    llama_sampler* sampler = llama_sampler_chain_init(llama_sampler_chain_default_params());
    llama_sampler_chain_add(sampler, llama_sampler_init_top_k(40));
    llama_sampler_chain_add(sampler, llama_sampler_init_top_p(0.9f, 1));
    llama_sampler_chain_add(sampler, llama_sampler_init_temp(0.8f));

    LlamaHandle* handle = new LlamaHandle{model, ctx, sampler};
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

    // Tokenize the prompt.
    const int n_prompt_tokens = -llama_tokenize(
        llama_model_get(handle->ctx), prompt, strlen(prompt),
        nullptr, 0, true, true);

    std::vector<llama_token> tokens(n_prompt_tokens);
    llama_tokenize(
        llama_model_get(handle->ctx), prompt, strlen(prompt),
        tokens.data(), tokens.size(), true, true);

    // Evaluate the prompt batch.
    llama_batch batch = llama_batch_get_one(tokens.data(), tokens.size());
    if (llama_decode(handle->ctx, batch) != 0) {
        set_error("llama_decode failed during prompt evaluation");
        return -1;
    }

    // Generate tokens.
    char piece_buf[256];
    for (int i = 0; i < max_tokens; i++) {
        llama_token token_id = llama_sampler_sample(handle->sampler, handle->ctx, -1);
        llama_sampler_accept(handle->sampler, token_id);

        if (llama_token_is_eog(llama_model_get(handle->ctx), token_id)) {
            break;
        }

        int n = llama_token_to_piece(
            llama_model_get(handle->ctx), token_id,
            piece_buf, sizeof(piece_buf) - 1, 0, true);
        if (n < 0) break;
        piece_buf[n] = '\0';

        if (callback && callback(piece_buf, user_data) != 0) {
            break; // Dart side requested early stop.
        }

        // Advance the context by one token.
        batch = llama_batch_get_one(&token_id, 1);
        if (llama_decode(handle->ctx, batch) != 0) {
            set_error("llama_decode failed during generation");
            return -1;
        }
    }

    llama_kv_cache_clear(handle->ctx);
    g_last_error.clear();
    return 0;
}

void llama_dart_free(LlamaHandle* handle) {
    if (!handle) return;
    if (handle->sampler) llama_sampler_free(handle->sampler);
    if (handle->ctx)     llama_free(handle->ctx);
    if (handle->model)   llama_model_free(handle->model);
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
