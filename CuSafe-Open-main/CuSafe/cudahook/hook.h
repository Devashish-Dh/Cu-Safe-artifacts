#ifndef HOOK_H
#define HOOK_H
#include "stdint.h"
#include "stdbool.h"
#include "uthash.h"
#define NV_ESC_RM_ALLOC 0x2B
#define NV01_MEMORY_LOCAL_USER (0x00000040)
#define UVM_INITIALIZE (0x30000001)
#define UVM_MAP_EXTERNAL_ALLOCATION (33)
#define UVM_CREATE_EXTERNAL_RANGE (73)
struct uvmMapAttr {
  uint8_t uuid[16];
  uint32_t mapType;
  uint32_t cacheType;
  uint32_t formatType;
  uint32_t elemBits;
  uint32_t compType;
};

struct RMALLOC_ARGS {
  uint32_t hRoot;
  uint32_t hObjParent;
  uint32_t hObjNew; // [OUT]
  uint32_t hClass;
  uint64_t pAllocParms __builtin_align__(8);
  uint32_t paramsSize;
  uint32_t status;
};

struct EXTERN_CREATE_ARGS {
  uint64_t base __builtin_align__(8);
  uint64_t length __builtin_align__(8);
  uint32_t status;
};

struct EXTERN_MAP_ARGS {
  uint64_t base __builtin_align__(8);
  uint64_t size __builtin_align__(8);
  uint64_t offset;
  struct uvmMapAttr mapAttr[32 * 8];
  uint64_t attrCnt __builtin_align__(8);
  int32_t rmCtrlFd;
  uint32_t hClient;
  uint32_t hMemory;
  uint32_t status;
};

struct INIT_ARGS {
  uint64_t flags __builtin_align__(8);
  uint32_t status;
};

struct physMemObj {
  uint32_t hMemory;
  uint32_t hClass;
  UT_hash_handle hhMemory;
};

struct virtMemObj {
  struct physMemObj *physMemObj;
  uint64_t virtBase;
  uint64_t virtSize;
  struct EXTERN_MAP_ARGS mapArgs;
  /* used to find the va_space of the object */
  int fd;
  bool isExtra;
  UT_hash_handle hhVirtBase;
};

struct cudaAllocObj {
  uint64_t base;
  uint64_t size;
  UT_hash_handle hhBaseSize;
};

const int cudaAllocObjKeySize = offsetof(struct cudaAllocObj, size) +
                                sizeof(uint64_t) -
                                offsetof(struct cudaAllocObj, base);

#endif // HOOK_H
