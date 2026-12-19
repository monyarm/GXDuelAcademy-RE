#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");

void F_080E2B98(s32 start, s32 end);

void F_080E2BF4(void);

void ClearScreenFade(void) {
    u32 v;
    v = SysState_[0x1F0] & (~0x3F);
    do {
        SysState_[0x1F0] = v;
    } while (0);
    *((vu16 *)0x04000050) = 0;
    *((vu16 *)0x04000054) = 0;
}
