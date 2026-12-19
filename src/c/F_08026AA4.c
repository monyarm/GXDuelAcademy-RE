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

M2C_UNK DuelPromptPostDiscardCost(M2C_UNK, M2C_UNK, u16, u16, s32); /* extern */

void F_08026AA4(M2C_UNK arg0, M2C_UNK arg1, u16 arg2, u16 arg3) {
    DuelPromptPostDiscardCost(arg0, arg1, arg2, arg3, 0xFF);
}
