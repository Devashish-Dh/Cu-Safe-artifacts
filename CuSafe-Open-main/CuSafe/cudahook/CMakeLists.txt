project(cudahook C)

set(CMAKE_C_STANDARD 99)

add_library(cudahook SHARED hook.c alloc.c bitmap.c)
add_executable(cudahook_test alloc.c bitmap.c test.c)

target_link_libraries(cudahook dl)
target_link_libraries(cudahook cuda)
target_link_libraries(cudahook_test cuda)

set_target_properties(cudahook PROPERTIES OUTPUT_NAME "cudahook")
set_target_properties(cudahook_test PROPERTIES OUTPUT_NAME "cudahook_test")

target_include_directories(cudahook PRIVATE ${CUDAToolkit_INCLUDE_DIRS})
target_include_directories(cudahook_test PRIVATE ${CUDAToolkit_INCLUDE_DIRS})

