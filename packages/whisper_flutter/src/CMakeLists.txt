# CMakeLists.txt for the whisper_flutter native bridge library.
# Referenced by windows/CMakeLists.txt (and android/ios/macos/linux equivalents).

cmake_minimum_required(VERSION 3.14)
project(whisper_flutter_src VERSION 0.1.0 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ── whisper.cpp submodule ────────────────────────────────────────────────────
set(WHISPER_DIR "${CMAKE_CURRENT_SOURCE_DIR}/whisper.cpp")
if(NOT EXISTS "${WHISPER_DIR}/CMakeLists.txt")
    message(FATAL_ERROR
        "whisper.cpp submodule not found at ${WHISPER_DIR}.\n"
        "Run: git submodule update --init --recursive packages/whisper_flutter/src/whisper.cpp")
endif()

# Disable everything we don't need.
set(WHISPER_BUILD_TESTS    OFF CACHE BOOL "" FORCE)
set(WHISPER_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(GGML_BUILD_TESTS       OFF CACHE BOOL "" FORCE)
set(GGML_BUILD_EXAMPLES    OFF CACHE BOOL "" FORCE)

# Acceleration options — OFF by default (CPU).
option(GGML_METAL  "Enable Metal (iOS/macOS)"  OFF)
option(GGML_VULKAN "Enable Vulkan"             OFF)
option(GGML_CUDA   "Enable CUDA"               OFF)

# ── ggml target collision guard ──────────────────────────────────────────────
# When llama_flutter and whisper_flutter are both compiled in the same Flutter
# CMake build tree, both llama.cpp and whisper.cpp try to define a CMake target
# named "ggml". CMake only allows one target per name in a build tree.
#
# If "ggml" is already defined (by llama_flutter), we tell whisper.cpp to skip
# building its own ggml and instead link against the existing target.
#
# IMPORTANT: This requires whisper.cpp and llama.cpp to bundle the same ggml
# API version. Pin both submodules to releases from the same time period.
# If you see "function does not take N arguments" errors in whisper.cpp, the
# two ggml versions are mismatched — update your submodule pins accordingly
# and run: git submodule update --init --recursive
if(TARGET ggml)
    message(STATUS
        "whisper_flutter: 'ggml' target already defined (by llama_flutter). "
        "Whisper will link against the existing ggml build. "
        "Ensure llama.cpp and whisper.cpp submodules use matching ggml APIs.")
    # Tell whisper.cpp's CMakeLists to skip its own ggml subdirectory.
    # whisper.cpp >=1.6 respects GGML_STANDALONE=ON to skip re-adding ggml.
    set(GGML_STANDALONE ON CACHE BOOL "Reuse existing ggml target" FORCE)
endif()

add_subdirectory(${WHISPER_DIR} whisper_cpp EXCLUDE_FROM_ALL)

# If whisper's ggml was skipped, ensure its headers are still reachable for
# whisper.cpp's own source compilation via the shared ggml target's interface.
if(TARGET ggml AND TARGET whisper)
    target_include_directories(whisper PRIVATE
        "${WHISPER_DIR}/ggml/include"
    )
endif()

# ── Bridge shared library ────────────────────────────────────────────────────
add_library(whisper_flutter SHARED
    "${CMAKE_CURRENT_SOURCE_DIR}/whisper_dart_bridge.cpp"
)

target_compile_definitions(whisper_flutter PRIVATE DART_SHARED_LIB)

target_include_directories(whisper_flutter PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
    "${WHISPER_DIR}/include"
    "${WHISPER_DIR}/ggml/include"
)

target_link_libraries(whisper_flutter PRIVATE whisper)

if(CMAKE_BUILD_TYPE STREQUAL "Release")
    if(APPLE)
        add_custom_command(TARGET whisper_flutter POST_BUILD
            COMMAND strip -x $<TARGET_FILE:whisper_flutter>)
    elseif(UNIX)
        add_custom_command(TARGET whisper_flutter POST_BUILD
            COMMAND strip --strip-unneeded $<TARGET_FILE:whisper_flutter>)
    endif()
endif()
