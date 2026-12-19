// compiler: agbcc
#include "global.h"

/* machine draft (m2c) for agbcc-own-8ce35cdf -mthumb-interwork -O2, tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef s32 M2C_UNK;
typedef s8 M2C_UNK8;
typedef s16 M2C_UNK16;
typedef s32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((s8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr)           ((type)(expr))
#define M2C_ERROR(desc)                   (0)
#define M2C_CARRY                         0
#define M2C_OVERFLOW(a)                   (0)
#endif

void F_080D64DC(void) {
    *(s16 *)0x0400004A = 0x3F;
    *(s16 *)0x04000048 = 0x3B;
    *(s16 *)0x04000044 = 0xA0;
    *(s16 *)0x04000040 = 0xF0;
    *(u16 *)0x04000000 |= 0x2400;
}
