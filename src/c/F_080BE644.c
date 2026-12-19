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

M2C_UNK F_080E2E6C(s32, s32, s32); /* extern */

void F_080BE644(s32 arg0, s32 arg1) {
    s32 temp_r4;
    s32 temp_r5;

    temp_r5 = (arg0 * 0xD) + 0xE;
    temp_r4 = arg1 * 0x13;
    F_080E2E6C(((temp_r4 + 0x26) << 0x10) | temp_r5, 0x40, 0xA680);
    F_080E2E6C(temp_r5 | ((temp_r4 + 0x36) << 0x10), 0x4000, 0xA6C0);
}
