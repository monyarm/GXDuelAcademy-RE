#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");

void F_080E2584(void);

void FadeScreenToBlack(void) {
    u32 v;
    v = (SysState_[0x1F0] & ~0x3F) | 0x1F;
    SysState_[0x1F0] = v;
    REG_BLDCNT = 0x3FFF;
    REG_BLDY = (v << 26) >> 26;
}
