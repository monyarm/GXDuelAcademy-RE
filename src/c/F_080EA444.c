#include "global.h"

extern s32 IrqHandlerTable__s32[] asm("IrqHandlerTable");

s32 F_080EA444(void) {
    REG_IME = 0;
    REG_IE = 65533 & REG_IE;
    IrqHandlerTable__s32[1] = 0;
    REG_IME = 1;
    REG_DISPCNT = 0;
    F_080E6E10();
    return 1;
}
