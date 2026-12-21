#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");

void ClearScreenFade(void) {
    u32 v;
    v = SysState_[0x1F0] & (~0x3F);
    do {
        SysState_[0x1F0] = v;
    } while (0);
    *((vu16 *)&REG_BLDCNT) = 0;
    *((vu16 *)&REG_BLDY) = 0;
}
