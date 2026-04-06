# CMakeLists.txt for the llama_flutter native bridge library.
# Referenced by:
#   windows/CMakeLists.txt
#   (android/CMakeLists.txt, ios/CMakeLists.txt, etc. — to be added)

cmake_minimum_required(VERSION 3.14)
project(llama_flutter_src VERSION 0.1.0 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ── llama.cpp submodule ──────────────────────────────────────────────────────
set(LLAMA_DIR "${CMAKE_CURRENT_SOURCE_DIR}/llama.cpp")
if(NOT EXISTS "${LLAMA_DIR}/CMakeLists.txt")
    message(FATAL_ERROR
        "llama.cpp submodule not found at ${LLAMA_DIR}.\n"
        "Run: git submodule update --init packages/llama_flutter/src/llama.cpp")
endif()

# Disable everything we don't need to keep build times short.
set(LLAMA_BUILD_TESTS    OFF CACHE BOOL "" FORCE)
set(LLAMA_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(LLAMA_BUILD_SERVER   OFF CACHE BOOL "" FORCE)
set(GGML_BUILD_TESTS     OFF CACHE BOOL "" FORCE)
set(GGML_BUILD_EXAMPLES  OFF CACHE BOOL "" FORCE)

# Hardware acceleration — OFF by default (CPU). Override per platform:
#   Android:   GGML_VULKAN=ON
#   iOS/macOS: GGML_METAL=ON
#   Windows:   GGML_CUDA=ON  (optional, requires CUDA Toolkit)
option(GGML_METAL  "Enable Metal (iOS/macOS)"  OFF)
option(GGML_VULKAN "Enable Vulkan"             OFF)
option(GGML_CUDA   "Enable CUDA"               OFF)

add_subdirectory(${LLAMA_DIR} llama_cpp EXCLUDE_FROM_ALL)

# ── Bridge shared library ────────────────────────────────────────────────────
add_library(llama_flutter SHARED
    "${CMAKE_CURRENT_SOURCE_DIR}/llama_dart_bridge.cpp"
)

# LLAMA_SHARED + LLAMA_BUILD ensure llama.h uses dllexport/dllimport correctly
# on Windows when llama is compiled as a static lib linked into our DLL.
target_compile_definitions(llama_flutter PRIVATE
    DART_SHARED_LIB   # tells Dart FFI this is a shared library
)

target_include_directories(llama_flutter PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
    "${LLAMA_DIR}/include"
    "${LLAMA_DIR}/ggml/include"
)

target_link_libraries(llama_flutter PRIVATE llama)

# On Windows, export all symbols from the bridge (bridge uses extern "C" so
# this is safe; no C++ name mangling leaks through).
if(WIN32)
    set_target_properties(llama_flutter PROPERTIES
        WINDOWS_EXPORT_ALL_SYMBOLS OFF  # we use explicit extern "C" exports
    )
endif()

# Strip in Release on Unix platforms.
if(CMAKE_BUILD_TYPE STREQUAL "Release")
    if(APPLE)
        add_custom_command(TARGET llama_flutter POST_BUILD
            COMMAND strip -x $<TARGET_FILE:llama_flutter>)
    elseif(UNIX)
        add_custom_command(TARGET llama_flutter POST_BUILD
            COMMAND strip --strip-unneeded $<TARGET_FILE:llama_flutter>)
    endif()
endif()
