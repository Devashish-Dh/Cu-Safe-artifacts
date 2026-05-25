# CuSafe-Open

## Compile LLVM

We need a functional LLVM build to compile and instrument the CUDA code. Please
follow the official [guide](https://llvm.org/docs/GettingStarted.html), and use
the following command to configure the build:

```bash
cmake -S llvm -B build -G Ninja -DCMAKE_INSTALL_PREFIX=/home/john/llvm-project/output -DLLVM_TARGETS_TO_BUILD="NVPTX;X86" -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS="clang;llvm;clang-tools-extra;lld" -DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi;libunwind" -DLLVM_ENABLE_DUMP=ON
```

## Compile CuSafe

We use a standalone LLVM build system for CuSafe. Ensure you use the above LLVM
build to compile CuSafe.

```bash 
cd CuSafe
vim CMakeList.txt       # Change the CMAKE_MODULE_PATH and LLVM to your LLVM build path 
mkdir build && cd build 
cmake .. 
make 
```

You can see two files in the `build` directory: `cudahook/libcudahook.so` and
`cusafe_pass/libCuSafePass.so`. The former is the CUDA hook library, and the
latter is the LLVM pass library.

## Benchmarks

### General Instructions
Each benchmark has its own directory and `Makefile`, which contains the variable for the search path of 

1. LLVM build path
2. CuSafe build path

You will need to change these variables in the `Makefile` before running the benchmarks.

### Security Evaluation

Security evaluation is in the `sec_eval` directory. It contains a `readme.md` with detailed description of each testcases.

The following commands will compile and run the `double_free1` benchmark:
```bash
cd double_free1
vim Makefile  # Change the LLVM and CuSafe path
make
./double_free
LD_PRELOAD=<path>/build/libcudahook.so ./double_free-opt
```

### LLaMA Benchmark
Due to the large size of the LLaMA model, we only provide the executable files for the LLaMA benchmark.
You can download the weights from Hugging Face.

```bash
cd llama2.cu
vim Makefile  # Change the LLVM and CuSafe path
make
LD_PRELOAD=<path>/build/libcudahook.so ./llama2-opt ./7bmodel.bin -i test
```

### Rodinia Benchmark

Located in the `rodinia/cuda` directory.
This benchmark requires data from [here](https://www.cs.virginia.edu/~skadron/lava/rodinia/downloads.html)

Each benchmark has its own `Makefile`, and can be run with the following commands:

```bash
cd rodinia/cuda/<benchmark>
vim Makefile  # Change the LLVM and CuSafe path
make
LD_PRELOAD=<path>/build/libcudahook.so ./<benchmark>-opt <args>
```

### Tango Benchmark

Located in the `tango/GPU` directory.
This benchmark requires data from [here](https://gitlab.com/Tango-DNNbench/Tango)

```bash
cd tango/GPU/<benchmark>
vim Makefile  # Change the LLVM and CuSafe path
make
LD_PRELOAD=<path>/build/libcudahook.so ./<benchmark>-opt <args>
```

### PolyBench Benchmark

Located in the `polybench` directory.

```bash
cd polybench/<benchmark>
vim Makefile  # Change the LLVM and CuSafe path
make
LD_PRELOAD=<path>/build/libcudahook.so ./<benchmark>-opt <args>
```
