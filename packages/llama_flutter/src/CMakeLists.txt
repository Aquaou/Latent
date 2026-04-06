# CMakeLists.txt for llama_flutter native library.
# This file is referenced by android/CMakeLists.txt, windows/CMakeLists.txt,
# macos/CMakeLists.txt, and linux/CMakeLists.txt.

cmake_minimum_required(VERSION 3.18)
project(llama_flutter VERSION 0.1.0 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ── llama.cpp submodule ──────────────────────────────────────────────────────
# The submodule is expected at: packages/llama_flutter/src/llama.cpp/
# Pin to a specific SHA with: git submodule update --init packages/llama_flutter/src/llama.cpp
# Then commit the .gitmodules change to lock the version.

set(LLAMA_DIR "${CMAKE_CURRENT_SOURCE_DIR}/llama.cpp")
if(NOT EXISTS "${LLAMA_DIR}/CMakeLists.txt")
    message(FATAL_ERROR
        "llama.cpp submodule not found at ${LLAMA_DIR}. "
        "Run: git submodule update --init packages/llama_flutter/src/llama.cpp")
endif()

# Hardware acceleration flags — set by each platform's CMakeLists.
# Defaults: CPU only. Override in platform CMakeLists:
#   Android:  -DGGML_VULKAN=ON
#   iOS/macOS: -DGGML_METAL=ON
#   Windows (optional): -DGGML_CUDA=ON
#   Linux (optional):   -DGGML_CUDA=ON or -DGGML_VULKAN=ON
option(GGML_METAL  "Enable Metal (iOS/macOS)"  OFF)
option(GGML_VULKAN "Enable Vulkan (Android/Linux/Windows)" OFF)
option(GGML_CUDA   "Enable CUDA (Windows/Linux)" OFF)

add_subdirectory(${LLAMA_DIR} llama_cpp EXCLUDE_FROM_ALL)

# ── Bridge library ───────────────────────────────────────────────────────────
add_library(llama_flutter SHARED
    "${CMAKE_CURRENT_SOURCE_DIR}/llama_dart_bridge.cpp"
)

target_include_directories(llama_flutter PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
    "${LLAMA_DIR}/include"
)

target_link_libraries(llama_flutter PRIVATE llama ggml)

# Strip debug symbols in release builds to reduce binary size.
if(CMAKE_BUILD_TYPE STREQUAL "Release")
    if(APPLE)
        add_custom_command(TARGET llama_flutter POST_BUILD
            COMMAND strip -x $<TARGET_FILE:llama_flutter>)
    elseif(UNIX)
        add_custom_command(TARGET llama_flutter POST_BUILD
            COMMAND strip --strip-unneeded $<TARGET_FILE:llama_flutter>)
    endif()
endif()
