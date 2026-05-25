#ifndef ALLOC_H
#define ALLOC_H
#include <stdlib.h>
#include <stdint.h>
#include <stdbool.h>

#define COMMON_PREFIX (0x00UL << 44)
#define CLS_VA_SIZE   (1UL << 40) // 1024 GiB per class; under 16 Byte cases, takes 0.625 GiB for bitmap.

enum gran_t {
  GR2M = 2097152,
  GR512M = 536870912,
};

enum phys_sizes {
  PS4K = 4096,
  PS2M = 2097152,
  PS512M = 536870912,
};

enum cls_sizes {
  CLS_START,
  CS16B,
  CS32B,
  CS64B,
  CS128B,
  CS256B,
  CS512B,
  CS1K,
  CS2K,
  CS4K,
  CS8K,
  CS16K,
  CS32K,
  CS64K,
  CS128K,
  CS256K,
  CS512K,
  CS1M,
  CS2M,
  CS4M,
  CS8M,
  CS16M,
  CS32M,
  CS64M,
  CS128M,
  CS256M,
  CS512M,
  CS1G,
  CS2G,
  CS4G,
  CS8G,
  CS16G,
  CS32G,
  CS64G,
  CLS_END,
};


bool init_cls_if_not();
uint64_t cls_get_chunk_num(enum cls_sizes cls) ;
int init_cls_allocs();
uint64_t alloc_cls(uint64_t size);
void free_cls(uint64_t va);
uint64_t va_to_cls(uint64_t va);
uint64_t cls_get_size(enum cls_sizes cls);
#endif
