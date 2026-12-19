#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");
void F_080E2B98(s32 start, s32 end);

void F_080E2BF4(void) {
    u16 *base;
    u8 *dst;
    u8 zero;
    F_080E2B98(0, 0x80);
    base = (u16 *)SysState_;
    dst = *(u8 **)(base + 0xDE) + 0x400;
    zero = 0;
    *dst = 0x80;
    (*(u8 **)(base + 0xDE))[0x401] = zero;
}

void ClearScreenFade(void);
