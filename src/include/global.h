#ifndef GLOBAL_H
#define GLOBAL_H

/* Types and hardware names only: a C file includes the RAM struct headers it uses
   (structs/<Name>.h; src/include/ram.h has them all), so a header edit rebuilds only its
   users. */

typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;
typedef unsigned long long u64;
typedef signed char s8;
typedef signed short s16;
typedef signed int s32;

#define NULL ((void *)0)

/* MASK_BIT(n): bit n as a mask.  BIT(x, n): bit n of x (nonzero when set).  FIELD(x, start, width):
   the width-bit field of x at bit start.  The mask comes first, as the matched code has it
   (`32 & x`): the operand order can change agbcc's registers; agbcc folds the constant masks
   and the zero shifts. */
#define MASK_BIT(n)            (1 << (n))
#define BIT(x, n)              (MASK_BIT(n) & (x))
#define HAS_BIT(x, n)          ((x) >> (n) & 1)
#define FIELD(x, start, width) ((((MASK_BIT(width) - 1) << (start)) & (x)) >> (start))

/* two values in one halfword, where the original does not use bitfields */
#define LOW_BYTE(halfword)  ((u8)(halfword))
#define HIGH_BYTE(halfword) ((halfword) >> 8)
#define HALFWORD(low, high) ((u8)(low) | (u8)(high) << 8)
/* and of a word that holds two halfwords: a position, a size, two parameters */
#define LOW_HALF(word)    ((u16)(word))
#define HIGH_HALF(word)   ((word) >> 16)
#define HALVES(low, high) ((low) | (high) << 16)

/* STATIC_ASSERT(condition, name): stops the compiler with "size of array `name' is negative" when the
   condition does not hold; emits nothing.  ASSERT_SIZE(ShopState, 0x2BF8): the size of struct ShopState. */
#define STATIC_ASSERT(condition, name) typedef char name[(condition) ? 1 : -1]
#define ARRAY_SIZE(array) (sizeof(array) / sizeof((array)[0]))
#define ASSERT_SIZE(tag, size)         STATIC_ASSERT(sizeof(struct tag) == (size), tag##_has_another_size)

/* IF(flag)(code): the code when the macro argument `flag` is 1, nothing when it is 0 */
#define IF(flag)  IF_(flag)
#define IF_(flag) IF_##flag
#define IF_0(...)
#define IF_1(...) __VA_ARGS__

#include "gba/gba.h"
#include "video.h"
#include "gba/syscall.h"

#endif
