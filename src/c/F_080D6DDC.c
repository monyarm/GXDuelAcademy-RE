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

M2C_UNK AddOamEntry(s32, s32, s32);     /* extern */
M2C_UNK F_080E347C(s32, s32, s32, s32); /* extern */

void F_080D6DDC(s32 arg0) {
    s32 temp_r4;

    temp_r4 = arg0 << 0x10;
    AddOamEntry(temp_r4, 0x4040, 0x8040);
    AddOamEntry(0x20 | temp_r4, 0x4040, 0x8041);
    AddOamEntry(0x40 | temp_r4, 0x4040, 0x8041);
    F_080E347C(temp_r4 | 0x60, 0x4000, 0x8040, 0x1000);
}
