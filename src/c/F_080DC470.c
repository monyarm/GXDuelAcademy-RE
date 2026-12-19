#include "global.h"

extern u32 IrqHandlerTable;

struct Off0
{
    u8 _pad0[24];
    s32 m24;
};
void F_080DC470(void) {
    REG_IME = 0;
    REG_IE = 65503 & REG_IE;
    REG_IME = 1;
    ((struct Off0 *)&IrqHandlerTable)->m24 = 0;
    F_080DDD10();
}
