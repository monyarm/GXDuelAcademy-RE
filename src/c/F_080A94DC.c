// flags: -O2 -fvolatile
#include "global.h"
#include "structs/ScreenWork.h"

extern u32 IrqHandlerTable;

#include "global.h"

extern u8 UnkRam_02004CC8;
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

M2C_UNK F_080A94A0(s32); /* extern */
M2C_UNK F_080E6EF8();    /* extern */
extern s32 IrqHandlerTable__s32[] asm("IrqHandlerTable");
extern u8 ScreenWork__u8[] asm("ScreenWork");

s32 F_080A94DC(void) {
    if (!(1 & ScreenWork__u8[0])) {
        F_080A94A0(((u32)&UnkRam_02004CC8));
        F_080E6EF8();
    }
    *(s16 *)&REG_IME = 0;
    REG_IE &= 0xFFFD;
    IrqHandlerTable__s32[1] = 0;
    *(s16 *)&REG_IME = 1;
    *(s16 *)&REG_DISPCNT = 0;
    return 1;
}
