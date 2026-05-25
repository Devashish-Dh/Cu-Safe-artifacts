add_library(CuSanPass MODULE CuSanPass.cpp CuSanUtil.cpp)


set_target_properties(CuSanPass PROPERTIES
            CXX_STANDARD 17
            CXX_EXTENSIONS OFF)
