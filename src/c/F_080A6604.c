#include "global.h"
#include "structs/SysState.h"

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

M2C_UNK F_08001E28(); /* extern */
M2C_UNK F_080A7E04(); /* extern */
extern void *SysState__vp[] asm("SysState");

void F_080A6604(void) {
    if (1 & M2C_FIELD(SysState__vp[119], u8 *, 0x544)) {
        F_08001E28();
        F_080A7E04();
    }
}
