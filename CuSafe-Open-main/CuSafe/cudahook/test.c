#include "alloc.h"
#include "cuda.h"
#include <stdio.h>
#include <unistd.h>

int main() {
  int ret;
  ret = init_cls_if_not();
  if (ret != 1) {
    printf("Failed to initialize class allocators");
    return ret;
  }
  uint64_t va1[CS32G], va2[CS32G];
  for (int i = CS16B; i < CS8G; i++) {
    va1[i] = alloc_cls(16UL << (i - CS16B));
    va2[i] = alloc_cls(16UL << (i - CS16B));
    printf("Allocated class %d, VA: 0x%lx\n", i, va1[i]);
    printf("Allocated class %d, VA: 0x%lx\n", i, va2[i]);
  }
  for (int i = CS2M; i < CS8G; i++) {
    free_cls(va1[i]);
    free_cls(va2[i]);
    printf("Freed class %d, VA: 0x%lx\n", i, va1[i]);
    printf("Freed class %d, VA: 0x%lx\n", i, va2[i]);
  }

  for (int i = CS2M; i < CS8G; i++) {
    va1[i] = alloc_cls(16UL << (i - CS16B));
    va2[i] = alloc_cls(16UL << (i - CS16B));
    printf("Allocated class %d, VA: 0x%lx\n", i, va1[i]);
    printf("Allocated class %d, VA: 0x%lx\n", i, va2[i]);
  }
  for (int i = CS2M; i < CS8G; i++) {
    free_cls(va1[i]);
    free_cls(va2[i]);
    printf("Freed class %d, VA: 0x%lx\n", i, va1[i]);
    printf("Freed class %d, VA: 0x%lx\n", i, va2[i]);
  }

}
