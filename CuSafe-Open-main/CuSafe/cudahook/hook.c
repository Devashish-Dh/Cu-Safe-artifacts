#include <fcntl.h>
#include <dlfcn.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>
#include <cuda_runtime_api.h>
#include <cuda.h>
#include "hook.h"
#include "../cusan_pass/common.h"
#include "alloc.h"

struct physMemObj *physMemObjTable = NULL;
struct virtMemObj *virtMemObjTable = NULL;
struct cudaAllocObj *cudaObjTable = NULL;

static int inside_cudamalloc = 0;

typedef cudaError_t (*cudaMallocType)(void **, size_t);
typedef int (*ioctl_t)(int fd, uint64_t request, ...);

ioctl_t real_ioctl = NULL;
cudaMallocType real_cudaMalloc = NULL;

cudaError_t cudaMalloc(void **devpp, size_t size) {
  CUresult ret = cuInit(0);
  printf("[cudaMalloc] called with size %lx\n", size);
  if (ret != CUDA_SUCCESS) {
    printf("init_cls_if_not: cuInit failed with error code %d\n", ret);
    return false; // Indicate error
  }
  CUcontext ctx;
  cuCtxGetCurrent(&ctx);
  if (!ctx) {
    cuDevicePrimaryCtxRetain(&ctx, 0);
    cuCtxSetCurrent(ctx);
  }
  size = size + 8; // reserve 8 bytes for size tag
  if (size < BASE_SIZE) {
    size = BASE_SIZE; // minimum allocation size
  }
  init_cls_if_not();
  inside_cudamalloc++;
  *devpp = (void *)alloc_cls(size);
  ret = cuMemsetD8((CUdeviceptr)*devpp, 0, size);
  if (ret != CUDA_SUCCESS) {
    printf("Error in cuMemsetD8: %d, addr: %p, size: %lx\n", ret, *devpp, size);
  }
  ret = cuMemcpyHtoD((CUdeviceptr)*devpp, &size, sizeof(size_t));
  if (ret != CUDA_SUCCESS)
    printf("Error in cuMemcpyHtoD: %d, addr: %p, size: %lx\n", ret, *devpp, size);
  *devpp += 8; // reserve 8 bytes for size tag
  inside_cudamalloc--;
  //__debug_print();
  return 0;
}

cudaError_t cudaFree(void *devPtr) {
  if (!devPtr)
    return cudaErrorInvalidValue;
  CUresult ret;
  uint64_t trueDevPtr = ((uint64_t)devPtr) - 8; // adjust for size tag
                                              //
  enum cls_sizes cls = va_to_cls(trueDevPtr);
  if (cls < CS16B || cls >= CLS_END) {
    printf("Error: invalid class size for cudaFree at %p\n", (void *)trueDevPtr);
    return cudaErrorInvalidValue;
  }
  uint64_t alignedSize = cls_get_size(cls);
  if ((trueDevPtr & (alignedSize - 1)) != 0) {
    printf("Error: unaligned pointer for cudaFree at %p\n", (void *)trueDevPtr);
    return cudaErrorInvalidValue;
  }

  uint64_t exactSize = 0;
  ret = cuMemcpyDtoH(&exactSize, trueDevPtr, sizeof(size_t));
  if (ret != CUDA_SUCCESS) {
    printf("Error in cuMemcpyDtoH : %d, addr: %p\n", ret, (void *)trueDevPtr);
    return cudaErrorUnknown;
  }
  if (exactSize < BASE_SIZE) {
    printf("Error: double free detected for cudaFree at %p\n", (void *)trueDevPtr);
    return cudaErrorInvalidValue;
  }
  exactSize = 0;
  ret = cuMemcpyHtoD(trueDevPtr, &exactSize, sizeof(uint64_t));
  if (ret != CUDA_SUCCESS) {
    printf("Error in cuMemcpyHtoD: %d, addr: %p\n", ret, (void *)trueDevPtr);
    return cudaErrorUnknown;
  }

  free_cls(trueDevPtr);
  return cudaSuccess;
}

/*
void handle_uvm_ioctl(int fd, uint64_t request, void *arg_ptr) {
  if (request != UVM_MAP_EXTERNAL_ALLOCATION)
    return;

  struct EXTERN_MAP_ARGS *args = (struct EXTERN_MAP_ARGS *)arg_ptr;
  struct physMemObj *physMemObj = NULL;
  HASH_FIND(hhMemory, physMemObjTable, &(args->hMemory), sizeof(uint32_t),
            physMemObj);
  // TODO: will cuda map memory other than NV01_MEMORY_LOCAL_USER?
  if (physMemObj == NULL || physMemObj->hClass != NV01_MEMORY_LOCAL_USER) {
    // for now we simply ignore
    return;
  }
  struct virtMemObj *virtMemObj = malloc(sizeof(struct virtMemObj));
  virtMemObj->fd = fd;
  virtMemObj->physMemObj = physMemObj;
  virtMemObj->virtBase = args->base;
  virtMemObj->virtSize = args->size;
  virtMemObj->mapArgs = *args;

  HASH_ADD(hhVirtBase, virtMemObjTable, virtBase, sizeof(uint64_t), virtMemObj);

  return;
}

void handle_rm_ioctl(uint64_t request, void *arg_ptr) {
  size_t arg_size = _IOC_SIZE(request);
  int arg_cmd = _IOC_NR(request);

  if (arg_cmd == NV_ESC_RM_ALLOC) {
    struct RMALLOC_ARGS *args = (struct RMALLOC_ARGS *)arg_ptr;
    struct physMemObj *physMemObj = malloc(sizeof(struct physMemObj));
    physMemObj->hMemory = args->hObjNew;
    physMemObj->hClass = args->hClass;
    HASH_ADD(hhMemory, physMemObjTable, hMemory, sizeof(uint32_t), physMemObj);
  }

  return;
}

int ioctl(int fd, uint64_t request, ...) {
  if (!real_ioctl) {
    real_ioctl = (ioctl_t)dlsym(RTLD_NEXT, "ioctl");
    if (!real_ioctl) {
      fprintf(stderr, "Error finding real ioctl: %s\n", dlerror());
      return -1;
    }
  }

  va_list args;
  void *argp;
  va_start(args, request);
  argp = va_arg(args, void *);
  va_end(args);

  int result = -1;
  result = real_ioctl(fd, request, argp);
  if (!inside_cudamalloc) {
    return result;
  }
  if (result != cudaSuccess)
    return result;
  char buf[256];
  resolve_fd(fd, buf, sizeof(buf));
  if (strcmp(buf, "/dev/nvidia-uvm") == 0) {
    handle_uvm_ioctl(fd, request, argp);
  } else if (strcmp(buf, "/dev/nvidiactl") == 0) {
    handle_rm_ioctl(request, argp);
  }
  return result;
}
*/
/*
int ceil_log2(uint64_t x) {
  if (x == 0)
    return 0;
  x--;
  int n = 0;
  while (x > 0) {
    x >>= 1;
    n++;
  }
  return n;
}

uint64_t tagPtr(uint64_t origp, uint32_t size) {
  size += 8;
  int tag = ceil_log2(size) - BASE_SIZE_LOG2 + 1;
  if (tag < 0) {
    tag = 1;
  }
  return (origp & ~EXT_MASK) | ((uint64_t)tag << EXT_OFF);
}

int extraMap(uint64_t origp, uint64_t devp, size_t cudaSize) {
  printf("BEGIN EXTRA MAP\n");

  struct virtMemObj *virtMemObj;
  HASH_FIND(hhVirtBase, virtMemObjTable, &(origp), sizeof(uint64_t),
            virtMemObj);
  if (virtMemObj == NULL) {
    fprintf(stderr, "Error finding virtMemObj: %lx\n", origp);
    return -1;
  }
  printf("[extraMap] virtMemObj %lx %lx\n", virtMemObj->virtBase,
         virtMemObj->virtSize);

  struct EXTERN_CREATE_ARGS args;
  args.base = (uint64_t)devp;
  args.length = virtMemObj->virtSize;
  args.status = 0;
  real_ioctl(virtMemObj->fd, UVM_CREATE_EXTERNAL_RANGE, &args);
  if (args.status != 0) {
    fprintf(stderr, "Error creating external range: %x\n", args.status);
    return -1;
  }

  struct EXTERN_MAP_ARGS mapArgs;
  mapArgs = virtMemObj->mapArgs;
  mapArgs.base = (uint64_t)devp;
  real_ioctl(virtMemObj->fd, UVM_MAP_EXTERNAL_ALLOCATION, &mapArgs);
  if (mapArgs.status != 0) {
    fprintf(stderr, "Error mapping external allocation: %x\n", mapArgs.status);
    return -1;
  }
  printf("[extraMap] mapArgs %lx %lx\n", mapArgs.base, mapArgs.size);

  cudaError_t err = cudaMemcpy((void *)origp, &cudaSize, sizeof(uint64_t),
                               cudaMemcpyHostToDevice);
  if (err != cudaSuccess) {
    fprintf(stderr, "Error copying memory: %d\n", err);
    return -1;
  }

  return 0;
}
void resolve_fd(int fd, char *buf, size_t size) {
  char proc_path[256];
  snprintf(proc_path, sizeof(proc_path), "/proc/self/fd/%d", fd);
  ssize_t len = readlink(proc_path, buf, size - 1);
  if (len != -1) {
    buf[len] = '\0';
  } else {
    perror("resolve_fd");
    exit(1);
  }
}
void __debug_print() {
  printf("--- SHOW cudaObjTable ---\n");
  struct cudaAllocObj *curCudaObj, *tmpCudaObj;
  HASH_ITER(hhBaseSize, cudaObjTable, curCudaObj, tmpCudaObj) {
    printf("%lx %lx\n", curCudaObj->base, curCudaObj->size);
  }

  printf("--- SHOW physMemObjTable ---\n");
  struct physMemObj *curPhysMemObj, *tmpPhysMemObj;
  HASH_ITER(hhMemory, physMemObjTable, curPhysMemObj, tmpPhysMemObj) {
    printf("%x\n", curPhysMemObj->hMemory);
  };

  printf("--- SHOW virtMemObjTable ---\n");
  struct virtMemObj *curVirtMemObj, *tmpVirtMemObj;
  HASH_ITER(hhVirtBase, virtMemObjTable, curVirtMemObj, tmpVirtMemObj) {
    printf("%d %lx %lx\n", curVirtMemObj->fd, curVirtMemObj->virtBase,
           curVirtMemObj->virtSize);
  }
}

*/
