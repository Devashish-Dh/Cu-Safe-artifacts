#ifndef COMMON_H
#define COMMON_H
#define MASK_BITS (6)
#define BIT_MASK ((1UL << MASK_BITS) - 1)

#define IS_INVALID_OFF (63)
#define IS_INVALID_MASK (1UL << IS_INVALID_OFF)

#define EPOCH_OFF (54)
#define EPOCH_BITS (6)
#define EPOCH_MASK (BIT_MASK << EPOCH_OFF)

#define IS_LOCAL_OFF (48)
#define IS_LOCAL_MASK (1UL << IS_LOCAL_OFF)
#define LOCAL_OFF (49)
#define LOCAL_BITS (6)
#define LOCAL_MASK ((BIT_MASK) << LOCAL_OFF)
#define LOCAL_ALL_MASK (IS_LOCAL_MASK | LOCAL_MASK | EPOCH_MASK)

#define EXT_OFF (41)
#define EXT_BITS (6)
#define EXT_MASK (BIT_MASK << EXT_OFF)
#define BASE_SIZE (16UL)
#define BASE_SIZE_0 (8UL)
#define BASE_SIZE_LOG2 (4UL)

#endif
