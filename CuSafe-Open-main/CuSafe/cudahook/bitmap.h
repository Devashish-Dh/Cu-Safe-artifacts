#ifndef BITMAP_H
#define BITMAP_H

#include <stdint.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

#define BITMAP_BITS_PER_WORD 64

#define BITMAP_WORD_INDEX(bit) ((bit) / BITMAP_BITS_PER_WORD)
#define BITMAP_BIT_OFFSET(bit) ((bit) % BITMAP_BITS_PER_WORD)

struct bitmap {
  uint64_t *map;          // Pointer to the bitmap data
  uint64_t size;          // Number of bits in the bitmap
  uint64_t size_in_words; // Number of words in the bitmap
};

struct bitmap *bitmap_create(uint64_t size);
void bitmap_destroy(struct bitmap *bitmap);

bool bitmap_test(struct bitmap *bitmap, uint64_t bit);

void bitmap_set(struct bitmap *bitmap, uint64_t bit);

void bitmap_clear(struct bitmap *bitmap, uint64_t bit);

uint64_t bitmap_find_first_unused(struct bitmap *bitmap);
uint64_t bitmap_rand_find_first_unused(struct bitmap *bitmap);
#endif // BITMAP_H
