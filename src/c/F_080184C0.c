// flags: -O1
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

M2C_UNK SendCardToGraveyard(s32, s32, u16); /* extern */
M2C_UNK ProcessCardActions();               /* extern */
M2C_UNK CleanupCardActions();               /* extern */

void F_080184C0(s32 arg0, s32 arg1, u16 arg2) {
    CleanupCardActions();
    SendCardToGraveyard(arg1, ((arg0 & 1) << 0xF) | 0x41, arg2);
    ProcessCardActions();
}
