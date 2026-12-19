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

s32 F_08010A30(s32, s32, u32, s32, s32, s32, u8 *); /* extern */
M2C_UNK F_0801AAA4(s32, u8);                        /* extern */
M2C_UNK F_0801AD6C(s32, s32);                       /* extern */

void F_080615CC(s32 arg0) {
    u8 spC;
    s32 temp_r0;

    temp_r0 = F_08010A30(0x1405, 0xFF, (u32)(0x10000 << arg0) >> 0x10, 0x20, 0x106, 0, &spC);
    if ((temp_r0 > 0) && (spC != 0xFF)) {
        F_0801AAA4(arg0, spC);
        F_0801AD6C(arg0, temp_r0 * 0x1F4);
    }
}
