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
#define FIELD(x, start, width) ((((MASK_BIT(width) - 1) << (start)) & (x)) >> (start))

#include "gba/gba.h"
#include "gba/syscall.h"

#endif
