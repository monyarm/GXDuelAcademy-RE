#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");

void FadeScreenToBlack(void) {
    u32 v;
    v = (SysState_[0x1F0] & ~0x3F) | 0x1F;
    SysState_[0x1F0] = v;
    REG_BLDCNT =
        BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDY = (v << 26) >> 26;
}
