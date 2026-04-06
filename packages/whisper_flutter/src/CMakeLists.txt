# CMakeLists.txt for the whisper_flutter native bridge library.
# Referenced by windows/CMakeLists.txt (and android/ios/macos/linux equivalents).
#
# ── Why we don't use add_subdirectory(whisper.cpp) ───────────────────────────
# Flutter compiles all plugins inside one CMake build tree.  llama_flutter also
# bundles ggml (via its llama.cpp submodule), and CMake requires target names to
# be unique across the whole build tree.  Calling add_subdirectory() on both
# llama.cpp and whisper.cpp would create two targets both named "ggml", causing
# a hard CMake error ("add_library cannot create imported target … which is
# already defined").
#
# Additionally, the two submodules often carry different ggml snapshots.  Sharing
# llama's ggml with whisper (or vice-versa) produces either compile errors
# (mismatched API signatures) or linker errors (missing symbols such as
# ggml_graph_node / ggml_log_set).
#
# Solution: compile whisper's bundled ggml sources DIRECTLY into a private
# static library named "whisper_ggml_private" (unique name → no collision),
# then compile whisper.cpp's single implementation file into the
# whisper_flutter shared library, linking against that private static lib.
# This keeps whisper fully isolated from llama with zero shared state.

cmake_minimum_required(VERSION 3.14)
project(whisper_flutter_src VERSION 0.1.0 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ── Locate submodule ─────────────────────────────────────────────────────────
set(WHISPER_DIR "${CMAKE_CURRENT_SOURCE_DIR}/whisper.cpp")
if(NOT EXISTS "${WHISPER_DIR}/ggml/src/ggml.c" AND
   NOT EXISTS "${WHISPER_DIR}/ggml/src/ggml.cpp")
    message(FATAL_ERROR
        "whisper.cpp submodule not found (or ggml subdir missing) at:\n"
        "  ${WHISPER_DIR}\n"
        "Run:  git submodule update --init --recursive "
        "packages/whisper_flutter/src/whisper.cpp")
endif()

# ── Collect ggml CPU sources ─────────────────────────────────────────────────
# Grab all C/C++ files under ggml/src, then strip out GPU and optional backends.
file(GLOB_RECURSE _ggml_srcs
    CONFIGURE_DEPENDS
    "${WHISPER_DIR}/ggml/src/*.c"
    "${WHISPER_DIR}/ggml/src/*.cpp"
)

# Backends to exclude (GPU / optional accelerators).
foreach(_excl cuda metal vulkan opencl sycl kompute rpc blas hip cann amx)
    list(FILTER _ggml_srcs EXCLUDE REGEX "ggml-${_excl}")
    list(FILTER _ggml_srcs EXCLUDE REGEX "[/\\\\]${_excl}[/\\\\]")
endforeach()

# Strip anything that looks like a test or benchmark helper.
list(FILTER _ggml_srcs EXCLUDE REGEX "[Tt]est")
list(FILTER _ggml_srcs EXCLUDE REGEX "[Bb]ench")

if(NOT _ggml_srcs)
    message(FATAL_ERROR
        "No ggml source files found under ${WHISPER_DIR}/ggml/src.\n"
        "Check that the submodule is properly initialised.")
endif()

# ── Locate whisper.cpp implementation file ───────────────────────────────────
# Post-1.5 layout: src/whisper.cpp.  Pre-1.5 layout: whisper.cpp at root.
if(EXISTS "${WHISPER_DIR}/src/whisper.cpp")
    set(_whisper_impl "${WHISPER_DIR}/src/whisper.cpp")
elseif(EXISTS "${WHISPER_DIR}/whisper.cpp")
    set(_whisper_impl "${WHISPER_DIR}/whisper.cpp")
else()
    message(FATAL_ERROR
        "Cannot find whisper.cpp implementation file in ${WHISPER_DIR}.\n"
        "Check submodule initialisation.")
endif()

# ── Private static ggml library (unique name avoids collision) ───────────────
add_library(whisper_ggml_private STATIC ${_ggml_srcs})

target_include_directories(whisper_ggml_private PUBLIC
    "${WHISPER_DIR}/ggml/include"   # public API: ggml.h, ggml-backend.h, etc.
    "${WHISPER_DIR}/ggml/src"       # internal: ggml-impl.h, ggml-common.h, etc.
)

# On some platforms ggml needs thread support or math libs.
find_package(Threads REQUIRED)
target_link_libraries(whisper_ggml_private PUBLIC Threads::Threads)
if(UNIX AND NOT APPLE)
    target_link_libraries(whisper_ggml_private PUBLIC m dl)
endif()
if(WIN32)
    # ggml timing helpers use winmm.
    target_link_libraries(whisper_ggml_private PUBLIC winmm)
endif()

set_target_properties(whisper_ggml_private PROPERTIES
    POSITION_INDEPENDENT_CODE ON)

# Silence the numerous narrowing / sign-conversion warnings from ggml; they are
# all benign and come from the upstream project.
if(MSVC)
    target_compile_options(whisper_ggml_private PRIVATE /W0)
else()
    target_compile_options(whisper_ggml_private PRIVATE -w)
endif()

# ── whisper_flutter shared library ──────────────────────────────────────────
add_library(whisper_flutter SHARED
    "${CMAKE_CURRENT_SOURCE_DIR}/whisper_dart_bridge.cpp"
    "${_whisper_impl}"
)

target_compile_definitions(whisper_flutter PRIVATE DART_SHARED_LIB)

target_include_directories(whisper_flutter PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
    "${WHISPER_DIR}/include"        # whisper.h
    "${WHISPER_DIR}/ggml/include"   # ggml.h, ggml-backend.h
    "${WHISPER_DIR}/ggml/src"       # ggml-impl.h (whisper.cpp includes this)
    "${WHISPER_DIR}/src"            # whisper-internal headers (if any)
)

target_link_libraries(whisper_flutter PRIVATE whisper_ggml_private)

# Strip release binaries on Unix to reduce DLL size.
if(CMAKE_BUILD_TYPE STREQUAL "Release")
    if(APPLE)
        add_custom_command(TARGET whisper_flutter POST_BUILD
            COMMAND strip -x $<TARGET_FILE:whisper_flutter>)
    elseif(UNIX)
        add_custom_command(TARGET whisper_flutter POST_BUILD
            COMMAND strip --strip-unneeded $<TARGET_FILE:whisper_flutter>)
    endif()
endif()
