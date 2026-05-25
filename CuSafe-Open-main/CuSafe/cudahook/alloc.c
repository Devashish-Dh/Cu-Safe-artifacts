#include "alloc.h"
#include "../cusan_pass/common.h"
#include "bitmap.h"
#include <assert.h>
#include <stdint.h>
#include <cuda_runtime_api.h>
#include <cuda.h>
#include "uthash.h"

static int DEBUG = 0;

#define dbg_printf(fmt, ...)                                                   \
  do {                                                                         \
    if (DEBUG)                                                                 \
      printf(fmt, ##__VA_ARGS__);                                              \
  } while (0)

struct gran_handle_t {
  CUmemGenericAllocationHandle handle;
  uint64_t gran_index;
  uint64_t gran_len;
  uint64_t va;
  UT_hash_handle hhGran;
};

struct cls_alloc {
  enum cls_sizes cls;
  uint64_t size; // 16 << (cls - CS16B) bytes
  uint64_t base_va;
  // VA/PA allocation granularity
  enum gran_t gran_size;
  // table for granularity handles
  struct gran_handle_t *gran_handle_table;
  // total number of granularity in this class
  uint64_t total_grans;
  // each chunk is a 2^n-aligned chunk
  uint64_t total_chunks;
  // bitmap for tracking allocated chunks
  struct bitmap *allocated;
  // bitmap for tracking if a chunk has PA/VA backed
  struct bitmap *grans_allocated;
  /* va/pa_allocated are always ahead of allocated */
  /* VA: ####0000 */
  /* AC: ##000000 */
};
uint64_t cls_size_chunk_to_gran(enum cls_sizes cls, uint64_t chunks);
uint64_t cls_index_chunk_to_gran(enum cls_sizes cls, uint64_t chunks);

int cls_cu_back_chunks(struct cls_alloc *alloc, uint64_t gran_index,
                       uint64_t gran_len);

int cls_cu_unback_chunks(struct cls_alloc *alloc, struct gran_handle_t *handle);

struct cls_alloc *cls_allocs[CLS_END];
int cls_initialized = 0;

bool init_cls_if_not() {
  cuInit(0);
  if (cls_initialized)
    return true;
  int ret = -1;

  ret = init_cls_allocs();
  if (ret < 0) {
    printf("init_cls_if_not: init_cls_allocs failed\n");
    return false; // Indicate error
  }

  cls_initialized = 1;
  return cls_initialized;
}

struct cls_alloc *cls_alloc_create(enum cls_sizes cls, uint64_t base_va,
                                   uint64_t va_size);
uint64_t cls_alloc_get_chunk(struct cls_alloc *alloc);

uint64_t cls_alloc_free_chunk(struct cls_alloc *alloc, uint64_t va);
uint64_t grans_per_chunk(enum cls_sizes cls);
uint64_t chunks_per_gran(enum cls_sizes cls);

uint64_t cls_get_total_va_size(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  return CLS_VA_SIZE; // Total VA size for each class
}

uint64_t cls_get_chunk_num(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  return (cls_get_total_va_size(cls) / (16ULL << (cls - CS16B)));
}

uint64_t cls_to_prefix(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  return COMMON_PREFIX | ((uint64_t)cls << EXT_OFF);
}
uint64_t va_to_cls(uint64_t va) { return (va & EXT_MASK) >> EXT_OFF; }
uint64_t cls_get_size(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  return 16ULL << (cls - CS16B); // Size in bytes
}
enum cls_sizes size_to_cls(uint64_t size) {
  if (size < 16)
    return CS16B;
  if (size > 1UL << 40) {
    printf("size_to_cls: size too large\n");
    return CLS_END; // Indicate error
  }
  return (64 - __builtin_clzll(size - 1)) - 3; // Calculate class size
}

int init_cls_allocs() {
  for (int i = CS16B; i <= CS32G; i++) {
    cls_allocs[i] =
        cls_alloc_create(i, cls_to_prefix(i), cls_get_total_va_size(i));
    if (!cls_allocs[i]) {
      printf("init_cls_allocs: cls_alloc_create failed\n");
      return -1; // Indicate error
    }
    CUdeviceptr result_va = 0;
    CUresult ret =
        cuMemAddressReserve(&result_va, cls_get_total_va_size(i),
                            cls_allocs[i]->size, cls_allocs[i]->base_va,
                            0); // Reserve VA space for CS16B
    if (ret != CUDA_SUCCESS) {
      printf("init_cls_allocs: cuMemAddressReserve failed with error code %d\n",
             ret);
      return -1; // Indicate error
    }
    assert(result_va == cls_allocs[i]->base_va);
  }
  return 0;
}

uint64_t alloc_cls(uint64_t size) {
  if (size > 16UL << (CLS_END - CS16B)) {
    printf("alloc_cls: size too large\n");
    return -1; // Indicate error
  }
  if (size < 16)
    size = 16;
  enum cls_sizes cls = size_to_cls(size);
  struct cls_alloc *alloc = cls_allocs[cls];
  dbg_printf("alloc_cls: size %lu, cls %d\n", size, cls);
  uint64_t chunk_index = cls_alloc_get_chunk(alloc);
  uint64_t min_grans = (size + alloc->gran_size - 1) / alloc->gran_size;
  uint64_t gran_begin = cls_index_chunk_to_gran(cls, chunk_index);
  uint64_t unbacked_gran_begin = gran_begin, cont_unbacked_grans = 0;
  for (int i = gran_begin; i < gran_begin + min_grans; i++) {
    if (bitmap_test(cls_allocs[cls]->grans_allocated, i) &&
        cont_unbacked_grans > 0) {
      cls_cu_back_chunks(cls_allocs[cls], unbacked_gran_begin,
                         cont_unbacked_grans);
      cont_unbacked_grans = 0; // Reset the count after backing
    } else if (!bitmap_test(cls_allocs[cls]->grans_allocated, i)) {
      if (cont_unbacked_grans == 0)
        unbacked_gran_begin = i; // Start a new unbacked granularity
      cont_unbacked_grans++;
      // premature backing
      bitmap_set(cls_allocs[cls]->grans_allocated, i);
    }
  }
  if (cont_unbacked_grans > 0)
    // Back the last unbacked granularity
    cls_cu_back_chunks(cls_allocs[cls], unbacked_gran_begin,
                       cont_unbacked_grans);
  return cls_allocs[cls]->base_va +
         (chunk_index * cls_allocs[cls]->size); // Return the VA
}

void free_cls(uint64_t va) {
  if (va < COMMON_PREFIX) {
    printf("free_cls: va is less than COMMON_PREFIX\n");
    return; // Indicate error
  }
  enum cls_sizes cls = va_to_cls(va);
  if (cls <= CLS_START || cls >= CLS_END) {
    printf("free_cls: invalid class size\n");
    return; // Indicate error
  }
  cls_alloc_free_chunk(cls_allocs[cls], va);
  uint64_t chunk_index = (va - cls_allocs[cls]->base_va) / cls_get_size(cls);
  uint64_t gran_begin = cls_index_chunk_to_gran(cls, chunk_index);
  struct gran_handle_t *gran_handle = NULL;
  HASH_FIND(hhGran, cls_allocs[cls]->gran_handle_table, &gran_begin,
            sizeof(uint64_t), gran_handle);
  if (!gran_handle) {
    printf("free_cls: gran_handle not found for gran_index %lx\n", gran_begin);
    return; // Indicate error
  }

  uint64_t gran_len = gran_handle->gran_len;
  if (grans_per_chunk(cls) > 1) {
    // chunk of this class exclusively uses multiple gran, release them all
    cls_cu_unback_chunks(cls_allocs[cls], gran_handle);
    for (uint64_t i = gran_begin; i < gran_begin + gran_len; i++)
      bitmap_clear(cls_allocs[cls]->grans_allocated, i);
  } else {
    // this class share single gran across chunks, we can only free grans what
    // no chunk uses
    uint64_t chunk_begin =
        chunk_index / chunks_per_gran(cls) * chunks_per_gran(cls);
    int is_used = 0;
    for (int i = chunk_begin; i < chunk_begin + chunks_per_gran(cls); i++) {
      if (bitmap_test(cls_allocs[cls]->allocated, i)) {
        is_used = 1; // this gran is used by some chunk
        break;
      }
    }
    if (!is_used) {
      cls_cu_unback_chunks(cls_allocs[cls], gran_handle);
      for (uint64_t i = gran_begin; i < gran_begin + gran_len; i++)
        bitmap_clear(cls_allocs[cls]->grans_allocated, i);
    }
  }
}

enum gran_t cls_get_gran(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  return GR2M;
  // else
  //   return GR512M;
}

uint64_t chunks_per_gran(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  uint64_t size = cls_get_size(cls);
  enum gran_t gran = cls_get_gran(cls);
  if (size > gran)
    return 0; // one gran is not sufficient
  else
    return gran / size; // number of chunks per granularity
}

uint64_t grans_per_chunk(enum cls_sizes cls) {
  assert(cls > CLS_START && cls < CLS_END);
  uint64_t size = cls_get_size(cls);
  enum gran_t gran = cls_get_gran(cls);
  if (size > gran)
    return size / gran; // we need this many granularity per chunk
  else
    return 1; // should use chunks_per_gran instead
}

struct gran_handle_t *alloc_gran_handle(struct cls_alloc *alloc,
                                        uint64_t gran_index, uint64_t gran_len,
                                        CUmemGenericAllocationHandle handle_val,
                                        uint64_t va) {
  struct gran_handle_t *handle = malloc(sizeof(struct gran_handle_t));
  if (!handle) {
    printf("cls_cu_back_chunks: malloc failed\n");
    return NULL; // Indicate error
  }
  handle->gran_index = gran_index;
  handle->handle = handle_val;
  handle->va = va;
  handle->gran_len = gran_len;
  HASH_ADD(hhGran, alloc->gran_handle_table, gran_index, sizeof(uint64_t),
           handle);
  return handle;
}

void free_gran_handle(struct cls_alloc *alloc, struct gran_handle_t *handle) {
  if (handle) {
    HASH_DELETE(hhGran, alloc->gran_handle_table, handle);
    free(handle);
  }
}

int cls_cu_back_chunks(struct cls_alloc *alloc, uint64_t gran_index,
                       uint64_t gran_len) {
  if (!alloc || !alloc->grans_allocated) {
    printf("cls_cu_back_chunks: alloc or bitmap is NULL\n");
    return -1; // Indicate error
  }
  // calc VA/PA, use cuda API to apply for them.
  uint64_t va = alloc->base_va + (gran_index * alloc->gran_size);
  uint64_t alloc_size = gran_len * alloc->gran_size;
  dbg_printf("vaddr: %lx, gran_index: %lu, gran_len: %lu\n", va, gran_index,
             gran_len);
  CUresult ret = CUDA_SUCCESS;

  CUmemGenericAllocationHandle handle;
  CUmemAllocationProp prop;
  memset(&prop, 0, sizeof(CUmemAllocationProp));
  prop.type = CU_MEM_ALLOCATION_TYPE_PINNED;
  prop.location.type = CU_MEM_LOCATION_TYPE_DEVICE;
  prop.location.id = 0;
  dbg_printf("cls_cu_back_chunks: device %d\n", 0);
  ret = cuMemCreate(&handle, alloc_size, &prop, 0);
  dbg_printf("cls_cu_back_chunks: cuMemCreate size %lx\n", alloc_size);
  if (ret != CUDA_SUCCESS) {
    printf("cls_cu_back_chunks: cuMemCreate failed with error code %d\n", ret);
    return -1; // Indicate error
  }
  ret = cuMemMap(va, alloc_size, 0, handle, 0);
  if (ret != CUDA_SUCCESS) {
    printf("cls_cu_back_chunks: cuMemMap failed with error code %d\n", ret);
    cuMemFree(handle);
    return -1; // Indicate error
  }
  // cuMemSetAccess is must
  CUmemAccessDesc access_desc;
  memset(&access_desc, 0, sizeof(CUmemAccessDesc));
  access_desc.location = prop.location;
  access_desc.flags = CU_MEM_ACCESS_FLAGS_PROT_READWRITE;
  ret = cuMemSetAccess(va, alloc_size, &access_desc, 1);
  if (ret != CUDA_SUCCESS) {
    printf("cls_cu_back_chunks: cuMemSetAccess failed with error code %d\n",
           ret);
    cuMemFree(handle);
    return -1; // Indicate error
  }
  alloc_gran_handle(alloc, gran_index, gran_len, handle, va);
  return 0; // Success
}

int cls_cu_unback_chunks(struct cls_alloc *alloc,
                         struct gran_handle_t *handle) {
  if (!alloc || !alloc->grans_allocated) {
    printf("cls_cu_unback_chunks: alloc or bitmap is NULL\n");
    return -1; // Indicate error
  }

  if (!handle) {
    printf("cls_cu_unback_chunks: handle not found for gran_index %lu\n",
           handle->gran_index);
    return -1; // Indicate error
  }
  CUresult ret = cuMemUnmap(handle->va, alloc->gran_size * handle->gran_len);
  if (ret != CUDA_SUCCESS) {
    printf("cls_cu_unback_chunks: cuMemUnmap failed with error code %d\n", ret);
    return -1; // Indicate error
  }
  ret = cuMemRelease(handle->handle);
  if (ret != CUDA_SUCCESS) {
    printf("cls_cu_unback_chunks: cuMemRelease failed with error code %d\n",
           ret);
    return -1; // Indicate error
  }
  // ret = cuMemAddressFree(handle->va, alloc->gran_size * handle->gran_len);
  // if (ret != CUDA_SUCCESS) {
  //   printf("cls_cu_unback_chunks: cuMemAddressFree failed with error code
  //   %d\n",
  //          ret);
  //   return -1; // Indicate error
  // }
  free_gran_handle(alloc, handle);

  return 0; // Success
}

uint64_t cls_index_chunk_to_gran(enum cls_sizes cls, uint64_t chunk_index) {
  assert(cls > CLS_START && cls < CLS_END);
  if (chunk_index >= cls_get_chunk_num(cls)) {
    printf("cls_index_chunk_to_gran: chunk_index out of bounds\n");
    return -1; // Indicate error
  }
  uint64_t gpc = grans_per_chunk(cls);
  if (gpc > 1)
    return chunk_index * gpc; // Multiple granularity per chunk
  else
    return chunk_index / chunks_per_gran(cls); // Single granularity per chunk
}

// this can be used to convert size
uint64_t cls_size_chunk_to_gran(enum cls_sizes cls, uint64_t chunks) {
  assert(cls > CLS_START && cls < CLS_END);
  if (chunks == 0)
    return 0;
  uint64_t gpc = grans_per_chunk(cls);
  uint64_t grans = 0;
  if (gpc > 1)
    grans = chunks * gpc;
  else
    grans = chunks / chunks_per_gran(cls);
  grans = grans > 0 ? grans : 1; // Ensure at least one granularity
  return grans;
}

// BROKEN: DONT USE
// This cannot properly handle gran_index in the gran_handle_table,
// making future allocations not finding the gran_handle.
/*
#define PREALLOC_CHUNKS 64
int prealloc_cls(struct cls_alloc *alloc) {
  // preallocation only for small classes
  if (alloc->cls > CS2M) {
    return 0;
  }

  uint64_t grans = cls_size_chunk_to_gran(alloc->cls, PREALLOC_CHUNKS);
  for (uint64_t i = 0; i < grans; i++)
    bitmap_set(alloc->grans_allocated, i);

  printf("cls_size: 0x%lx, preallocated 0x%x chunks, used %lu grans\n",
         alloc->size, PREALLOC_CHUNKS, grans);

  // Reserve VA space for preallocated chunks
  cls_cu_back_chunks(alloc, 0, grans);
  return 0; // Success
}
*/

struct cls_alloc *cls_alloc_create(enum cls_sizes cls, uint64_t base_va,
                                   uint64_t va_size) {
  struct cls_alloc *alloc = calloc(sizeof(struct cls_alloc), 1);
  if (!alloc)
    return NULL;
  assert(cls > CLS_START && cls < CLS_END);

  alloc->cls = cls;
  alloc->size = cls_get_size(cls);
  alloc->base_va = base_va;
  alloc->total_chunks = va_size / alloc->size;
  alloc->total_grans = va_size / cls_get_gran(cls);
  alloc->gran_size = cls_get_gran(cls);

  dbg_printf(
      "cls_alloc_create: cls %d, base_va %lx, total_chunks %lu, grans %lu\n",
      cls, base_va, alloc->total_chunks, alloc->total_grans);
  alloc->allocated = bitmap_create(alloc->total_chunks);
  alloc->grans_allocated = bitmap_create(alloc->total_grans);
  if (!alloc->allocated || !alloc->grans_allocated) {
    free(alloc);
    if (alloc->allocated)
      bitmap_destroy(alloc->allocated);
    if (alloc->grans_allocated)
      bitmap_destroy(alloc->grans_allocated);
    printf("cls_alloc_create: bitmap_create failed\n");
    return NULL;
  }
  // prealloc_cls(alloc);
  return alloc;
}

// returns chunk INDEX, not VA
uint64_t cls_alloc_get_chunk(struct cls_alloc *alloc) {
  if (!alloc || !alloc->allocated) {
    printf("cls_alloc_get_chunk: alloc or bitmap is NULL\n");
    return -1; // Indicate error
  }

  uint64_t chunk_index = bitmap_rand_find_first_unused(alloc->allocated);
  if (chunk_index == -1) {
    printf("cls_alloc_get_chunk: No unused chunks available\n");
    return -1; // Indicate no available chunks
  }
  bitmap_set(alloc->allocated, chunk_index);
  return chunk_index;
}

uint64_t cls_alloc_free_chunk(struct cls_alloc *alloc, uint64_t va) {
  if (!alloc || !alloc->allocated) {
    printf("cls_alloc_free_chunk: alloc or bitmap is NULL\n");
    return -1; // Indicate error
  }

  uint64_t chunk_index = (va - alloc->base_va) / alloc->size;
  if (chunk_index >= alloc->total_chunks) {
    printf("cls_alloc_free_chunk: Invalid chunk index\n");
    return -1; // Indicate invalid chunk index
  }

  bitmap_clear(alloc->allocated, chunk_index);
  return 0; // Success
}
