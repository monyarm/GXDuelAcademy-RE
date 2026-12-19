#include "global.h"

extern u32 IrqHandlerTable;

struct Off0
{
    u8 _pad0[4];
    s32 m4;
};
s32 F_080EA444(void) {
    REG_IME = 0;
    REG_IE = 65533 & REG_IE;
    ((struct Off0 *)&IrqHandlerTable)->m4 = 0;
    REG_IME = 1;
    *(u16 *)(128 << 19) = 0;
    F_080E6E10();
    return 1;
}
