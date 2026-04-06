# FFI plugin CMakeLists for llama_flutter (Windows).
#
# This is the correct template for a Flutter FFI-only plugin.
# It must NOT include flutter/CMakeLists.txt or runner/ — those belong
# only to the host application. Including them here causes duplicate
# CMake target errors (flutter, flutter_wrapper_plugin, etc.).
#
# Flutter reads this file when building the host app, expecting:
#   1. The native shared library to be built.
#   2. ${PROJECT_NAME}_bundled_libraries set in PARENT_SCOPE.

cmake_minimum_required(VERSION 3.14)
set(PROJECT_NAME "llama_flutter")
project(${PROJECT_NAME} LANGUAGES CXX C)

cmake_policy(VERSION 3.14...3.25)

# Build the bridge + llama.cpp from the shared src/ directory.
add_subdirectory("../src" src)

# Tell Flutter's build system which DLL to copy next to the executable.
set(llama_flutter_bundled_libraries
  $<TARGET_FILE:llama_flutter>
  PARENT_SCOPE
)
