#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");

void sub_080E2D94(void);

void F_080E2D98(u16 arg0, u16 arg1, u16 arg2);

void F_080E2DCC(u16 arg0, u32 arg1, u32 arg2) {
    u8 *base = SysState_;
    u8 *p = *(u8 **)(base + 0x1BC);

    p = p + (arg0 << 5);
    *(u16 *)(p + 6) = arg1 >> 16;
    *(u16 *)(p + 0xE) = arg1;
    *(u16 *)(p + 0x16) = arg2 >> 16;
    *(u16 *)(p + 0x1E) = arg2;
}

void F_080E2CFC(u16 arg0, u32 arg1, u32 arg2);
