cmake_minimum_required(VERSION 3.5)
project(cusafe)


list(APPEND CMAKE_MODULE_PATH /home/john/data/llvm-project/output/lib/cmake)
find_package(LLVM REQUIRED CONFIG PATHS /home/john/data/llvm-project/output/lib/cmake NO_DEFAULT_PATH)

message(STATUS "Found LLVM ${LLVM_PACKAGE_VERSION}")
message(STATUS "Using LLVMConfig.cmake in: ${LLVM_DIR}")

find_package(CUDAToolkit REQUIRED)

separate_arguments(LLVM_DEFINITIONS_LIST NATIVE_COMMAND ${LLVM_DEFINITIONS})
add_definitions(${LLVM_DEFINITIONS_LIST})
include_directories(${LLVM_INCLUDE_DIRS})

set(CMAKE_BUILD_TYPE Debug)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_subdirectory(cusafe_pass)
add_subdirectory(cudahook)
