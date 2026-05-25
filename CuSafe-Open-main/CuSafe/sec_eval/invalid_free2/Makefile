# 配置区
BIN_FILE = invalid_free
LLVM_BIN = /home/john/data/llvm-project/output/bin/

# 编译标志区
CXXFLAGS_HOST = -no-pie # 主机代码不使用 PIE
LDFLAGS_HOST = -lcuda -lcudart -lcudadevrt -lcudart_static -Xlinker -no-pie # 确保链接 CUDA runtime 库

CUDA_ARCH = sm_120
PTX_ARCH = compute_120

SRC_FILE = $(BIN_FILE).cu

# 规则区
all: $(BIN_FILE) $(BIN_FILE)-opt

# Host 端 LLVM IR
$(BIN_FILE).ll: $(SRC_FILE) $(BIN_FILE).fatbin
	$(LLVM_BIN)/clang++ $(SRC_FILE) --cuda-host-only \
	    -Xclang -fcuda-include-gpubinary -Xclang $(BIN_FILE).fatbin \
	    -S -g -c -emit-llvm $(CXXFLAGS_HOST)

# Host 端汇编 & 对象文件
$(BIN_FILE).o: $(BIN_FILE).ll
	$(LLVM_BIN)/llc $(BIN_FILE).ll -o $(BIN_FILE).s
	$(LLVM_BIN)/clang++ -c $(BIN_FILE).s -o $(BIN_FILE).o $(CXXFLAGS_HOST)

# Device 端 LLVM IR
$(BIN_FILE)-$(CUDA_ARCH).ll: $(SRC_FILE)
	$(LLVM_BIN)/clang++ -O1 -g -x cuda $(SRC_FILE) --cuda-device-only \
	    --cuda-gpu-arch=$(CUDA_ARCH) -S -emit-llvm -o $(BIN_FILE)-$(CUDA_ARCH).ll

# PTX 汇编
$(BIN_FILE).ptx: $(BIN_FILE)-$(CUDA_ARCH).ll
	$(LLVM_BIN)/llc -march=nvptx64 -mcpu=$(CUDA_ARCH) -mattr=+ptx64 \
	    $< -o $@

# PTX 二进制对象
$(BIN_FILE).ptx.o: $(BIN_FILE).ptx
	ptxas -m64 --gpu-name=$(CUDA_ARCH) $< -o $@

# fatbin 二进制
$(BIN_FILE).fatbin: $(BIN_FILE).ptx.o
	fatbinary --64 --create $@ \
	    --image=profile=$(CUDA_ARCH),file=$(BIN_FILE).ptx.o \
	    --image=profile=$(PTX_ARCH),file=$(BIN_FILE).ptx -link

# Device 端链接对象
$(BIN_FILE)_dlink.o: $(BIN_FILE).fatbin
	nvcc $(BIN_FILE).fatbin -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) \
	    -dlink -o $@ $(LDFLAGS_HOST)

# 最终链接
$(BIN_FILE): $(BIN_FILE).o $(BIN_FILE)_dlink.o
	nvcc -ccbin=$(LLVM_BIN)/clang++ -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) \
	    -o $@ $^ $(LDFLAGS_HOST)

# Sanitizer-related
$(BIN_FILE)-$(CUDA_ARCH)-opt.ll: $(BIN_FILE)-$(CUDA_ARCH).ll
	$(LLVM_BIN)/opt -load-pass-plugin /home/john/nvidia/CuSan/build/cusan_pass/libCuSanPass.so -S \
		-p="cusan-module" ./$(BIN_FILE)-$(CUDA_ARCH).ll -o ./$(BIN_FILE)-$(CUDA_ARCH)-opt.ll

$(BIN_FILE)-opt.ptx: $(BIN_FILE)-$(CUDA_ARCH)-opt.ll
	$(LLVM_BIN)/llc -march=nvptx64 -mcpu=$(CUDA_ARCH) -mattr=+ptx64 \
	    $< -o $@

$(BIN_FILE)-opt.ptx.o: $(BIN_FILE)-opt.ptx
	ptxas -m64 --gpu-name=$(CUDA_ARCH) $< -o $@

$(BIN_FILE)-opt.fatbin: $(BIN_FILE)-opt.ptx.o
	fatbinary --64 --create $@ \
	    --image=profile=$(CUDA_ARCH),file=$(BIN_FILE)-opt.ptx.o \
	    --image=profile=$(PTX_ARCH),file=$(BIN_FILE)-opt.ptx -link

$(BIN_FILE)_dlink-opt.o: $(BIN_FILE)-opt.fatbin
	nvcc $(BIN_FILE)-opt.fatbin -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) \
	    -dlink -o $@ $(LDFLAGS_HOST)

$(BIN_FILE)-opt.ll: $(SRC_FILE) $(BIN_FILE)-opt.fatbin
	$(LLVM_BIN)/clang++ $(SRC_FILE) --cuda-host-only \
	    -Xclang -fcuda-include-gpubinary -Xclang $(BIN_FILE)-opt.fatbin \
	    -S -c -emit-llvm $(CXXFLAGS_HOST) -o $@

$(BIN_FILE)-opt.o: $(BIN_FILE)-opt.ll
	$(LLVM_BIN)/llc $(BIN_FILE)-opt.ll -o $(BIN_FILE)-opt.s
	$(LLVM_BIN)/clang++ -c $(BIN_FILE)-opt.s -o $(BIN_FILE)-opt.o $(CXXFLAGS_HOST)


$(BIN_FILE)-opt: $(BIN_FILE)-opt.o $(BIN_FILE)_dlink-opt.o
	nvcc -ccbin=$(LLVM_BIN)/clang++ -gencode arch=$(PTX_ARCH),code=$(CUDA_ARCH) \
	    -o $@ $^ $(LDFLAGS_HOST)


# 清理规则
.PHONY: clean
clean:
	rm -f *.ll *.o *.s *.ptx *.fatbin $(BIN_FILE) $(BIN_FILE)-opt

