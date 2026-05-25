ifdef OUTPUT
override OUTPUT = -DOUTPUT
endif

C_C = /home/john/llvm-project/output/bin/clang
OMP_LIB = -lgomp
OMP_FLAG = -fopenmp

CUD_C = $(CUDA_DIR)/bin/nvcc

LDFLAGS_HOST = -lcuda -lcudart -lcudadevrt -lcudart_static -Xlinker -no-pie

LLVM_BIN = /home/john/llvm-project/output/bin/
CUDA_ARCH = sm_120
PTX_ARCH = compute_120
CUDA_FLAG = -arch sm_120
CXXFLAGS_HOST = -no-pie

.PRECIOUS: %-opt.ptx %.ptx %.fatbin %.ptx.o %.dev.ll %.cubin %.dev.o %-opt.dev.ll

BIN := b+tree

DEV := ./kernel/kernel_gpu_cuda_wrapper_2.cu ./kernel/kernel_gpu_cuda_wrapper.cu ./util/cuda/cuda.cu
DEV_O := $(DEV:.cu=.dev.o)
DEV_OPT := $(DEV:.cu=-opt.dev.o)
CUSAN_PASS := /home/john/nvidia/CuSan/build/cusan_pass/libCuSanPass.so

HOST := ./util/timer/timer.c ./util/num/num.c ./main.c
HOST_O := $(HOST:.c=.o)
HOST_CU_O := $(DEV:.cu=.host.o)
HOST_CU_OPT_O := $(DEV:.cu=-opt.host.o)

FATBIN_O := $(DEV:.cu=.fatbin)

all: $(BIN) $(BIN)-opt

%.dev.ll: %.cu
	$(LLVM_BIN)/clang++ -O2 -g -x cuda --cuda-device-only $< \
									--cuda-gpu-arch=$(CUDA_ARCH) \
									-S -emit-llvm \
									-o $@

%-opt.dev.ll: %.dev.ll
	$(LLVM_BIN)/opt -load-pass-plugin $(CUSAN_PASS) -S \
	-p="cusan-module" $< -o $@

%.ptx: %.dev.ll
	$(LLVM_BIN)/llc -march=nvptx64  -mattr=+ptx64 $< -o $@

%-opt.ptx: %-opt.dev.ll
	$(LLVM_BIN)/llc -march=nvptx64  -mattr=+ptx64 $< -o $@

%.cubin: %.ptx
	nvcc -ccbin=$(LLVM_BIN)/clang++ -arch=$(CUDA_ARCH) -cubin $< -o $@ -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH)

%-opt.cubin: %-opt.ptx
	nvcc -ccbin=$(LLVM_BIN)/clang++ -arch=$(CUDA_ARCH) -cubin $< -o $@ -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH)


%.fatbin: %.cubin
	nvcc -ccbin=$(LLVM_BIN)/clang++ -o $@ $< -arch=$(CUDA_ARCH) -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) --fatbin

%-opt.fatbin: %-opt.cubin
	nvcc -ccbin=$(LLVM_BIN)/clang++ -o $@ $< -arch=$(CUDA_ARCH) -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) --fatbin

%.dev.o: %.fatbin
	nvcc -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) -o $@ $< -dlink $(LDFLAGS_HOST)

%-opt.dev.o: %-opt.fatbin
	nvcc -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) -o $@ $< -dlink $(LDFLAGS_HOST)


%.o: %.c
	$(LLVM_BIN)/clang -O3 -c $< -o $@ $(CXXFLAGS_HOST)

# Important: we need to include the fatbin in the host compilation 
%.host.o: %.cu %.fatbin
	$(LLVM_BIN)/clang++ $< --cuda-host-only \
		-Xclang -fcuda-include-gpubinary -Xclang $(<:.cu=.fatbin) \
		-g -c $(CXXFLAGS_HOST) -o $@

%-opt.host.o: %.cu %-opt.fatbin
	$(LLVM_BIN)/clang++ $< --cuda-host-only \
		-Xclang -fcuda-include-gpubinary -Xclang $(<:.cu=-opt.fatbin) \
		-g -c $(CXXFLAGS_HOST) -o $@

$(BIN): $(HOST_CU_O) $(HOST_O)
	nvcc -o $@ $^ -lm -ccbin=$(LLVM_BIN)/clang++ -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) $(LDFLAGS_HOST) -allow-unsupported-compiler -lcublas

$(BIN)-opt: $(HOST_CU_OPT_O) $(HOST_O)
	nvcc -o $@ $^ -lm -ccbin=$(LLVM_BIN)/clang++ -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) $(LDFLAGS_HOST) -allow-unsupported-compiler -lcublas



.PHONY: clean
clean:
	rm -f $(BIN) $(HOST_O) $(HOST_CU_O) $(DEV_O) **/*.dev.ll **/*.ptx **/*.cubin **/*.fatbin **/*.o

