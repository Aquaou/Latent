# FFI plugin CMakeLists for whisper_flutter (Windows).
# See llama_flutter/windows/CMakeLists.txt for detailed explanation of
# why this differs from the method-channel plugin template.

cmake_minimum_required(VERSION 3.14)
set(PROJECT_NAME "whisper_flutter")
project(${PROJECT_NAME} LANGUAGES CXX C)

cmake_policy(VERSION 3.14...3.25)

add_subdirectory("../src" src)

set(whisper_flutter_bundled_libraries
  $<TARGET_FILE:whisper_flutter>
  PARENT_SCOPE
)
