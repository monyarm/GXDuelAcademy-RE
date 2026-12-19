// flags: -O2 -fvolatile
#include "global.h"

extern u32 IrqHandlerTable;

#include "global.h"

/* machine draft (m2c) for agbcc-own-8ce35cdf -mthumb-interwork -O2, tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef s32 M2C_UNK;
typedef s8 M2C_UNK8;
typedef s16 M2C_UNK16;
typedef s32 M2C_UNK32;
extern s32 IrqHandlerTable__s32[] asm("IrqHandlerTable");
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((s8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr)           ((type)(expr))
#define M2C_ERROR(desc)                   (0)
#define M2C_CARRY                         0
#define M2C_OVERFLOW(a)                   (0)
#endif

s32 F_080C4494(void) {
    *(s16 *)&REG_IME = 0;
    REG_IE &= 0xFFFD;
    IrqHandlerTable__s32[1] = 0;
    *(s16 *)&REG_IME = 1;
    M2C_FIELD((void *)0x04000000, s16 *, 0) = 0;
    M2C_FIELD((void *)0x04000000, s16 *, 0x50) = 0;
    M2C_FIELD(((void *)0x04000000 + 0x50), s16 *, 2) = 0;
    return 1;
}
