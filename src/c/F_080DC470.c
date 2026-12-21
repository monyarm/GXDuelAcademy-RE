#include "global.h"

extern s32 IrqHandlerTable__s32[] asm("IrqHandlerTable");

void F_080DC470(void) {
    REG_IME = 0;
    REG_IE = 65503 & REG_IE;
    REG_IME = 1;
    IrqHandlerTable__s32[6] = 0;
    F_080DDD10();
}
