#include "bitmap.h"
struct bitmap *bitmap_create(uint64_t size) {
  uint64_t size_in_words;
  if (size < BITMAP_BITS_PER_WORD) {
    size_in_words = 1; // At least one word needed
  } else {
    size_in_words = (size + BITMAP_BITS_PER_WORD - 1) / BITMAP_BITS_PER_WORD;
  }
  struct bitmap *bitmap = malloc(sizeof(struct bitmap));
  if (!bitmap)
    return 0;
  bitmap->size = size_in_words * BITMAP_BITS_PER_WORD;
  bitmap->size_in_words = size_in_words;
  bitmap->map = calloc(size_in_words, sizeof(uint64_t));
  if (!bitmap->map) {
    free(bitmap);
    return 0;
  }
  uint64_t excess_bits = bitmap->size - size;
  if (excess_bits > 0) {
    bitmap->map[size_in_words - 1] |= ~0ULL
                                      << (BITMAP_BITS_PER_WORD - excess_bits);
  }
  return bitmap;
}

uint64_t bitmap_rand_find_first_unused(struct bitmap *bitmap) {
  if (!bitmap)
    return -1; // Return -1 if bitmap is NULL
  int64_t mid = rand() % bitmap->size_in_words;
  for (int64_t i = mid; i < bitmap->size_in_words; i++) {
    if (bitmap->map[i] != UINT64_MAX) { // Check if the word is not fully used
      return i * BITMAP_BITS_PER_WORD + __builtin_ctzll(~bitmap->map[i]);
    }
  }
  for (int64_t i = mid - 1; i >= 0; i--) {
    if (bitmap->map[i] != UINT64_MAX) { // Check if the word is not fully used
      return i * BITMAP_BITS_PER_WORD + __builtin_ctzll(~bitmap->map[i]);
    }
  }
  return -1; // No unused bits found
}

uint64_t bitmap_find_first_unused(struct bitmap *bitmap) {
  if (!bitmap)
    return -1; // Return -1 if bitmap is NULL
  for (uint64_t i = 0; i < bitmap->size_in_words; i++) {
    if (bitmap->map[i] != UINT64_MAX) { // Check if the word is not fully used
      return i * BITMAP_BITS_PER_WORD + __builtin_ctzll(~bitmap->map[i]);
    }
  }
  return -1; // No unused bits found
}

void bitmap_destroy(struct bitmap *bitmap) {
  if (bitmap) {
    free(bitmap->map);
    free(bitmap);
  }
}

bool bitmap_test(struct bitmap *bitmap, uint64_t bit) {
  if (bit >= bitmap->size) {
    printf("Error: Bit TEST index out of bounds. %lx v.s. %lx\n", bit, bitmap->size);
    return false;
  }
  return (bitmap->map[BITMAP_WORD_INDEX(bit)] >> BITMAP_BIT_OFFSET(bit)) & 1;
}
void bitmap_set(struct bitmap *bitmap, uint64_t bit) {
  if (bit >= bitmap->size) {
    printf("Error: Bit SET index out of bounds. %lx v.s. %lx\n", bit, bitmap->size);
    return;
  }
  bitmap->map[BITMAP_WORD_INDEX(bit)] |= (1ULL << BITMAP_BIT_OFFSET(bit));
}
void bitmap_clear(struct bitmap *bitmap, uint64_t bit) {
  if (bit >= bitmap->size) {
    printf("Error: Bit CLEAR index out of bounds. %lx v.s. %lx\n", bit, bitmap->size);
    return;
  }
  bitmap->map[BITMAP_WORD_INDEX(bit)] &= ~(1ULL << BITMAP_BIT_OFFSET(bit));
}
