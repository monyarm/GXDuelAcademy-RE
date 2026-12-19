// flags: -O2 -fvolatile
#include "global.h"

extern u32 IrqHandlerTable;

#include "global.h"

extern s32 IrqHandlerTable__s32[] asm("IrqHandlerTable");

s32 F_080C4494(void) {
    *(s16 *)&REG_IME = 0;
    REG_IE &= 0xFFFD;
    IrqHandlerTable__s32[1] = 0;
    *(s16 *)&REG_IME = 1;
    (*(s16 *)((s8 *)((void *)&REG_DISPCNT) + (0))) = 0;
    (*(s16 *)((s8 *)((void *)&REG_DISPCNT) + (0x50))) = 0;
    (*(s16 *)((s8 *)(((void *)&REG_DISPCNT + 0x50)) + (2))) = 0;
    return 1;
}
