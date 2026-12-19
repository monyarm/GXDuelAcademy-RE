#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");
void F_080E2B98(s32 start, s32 end);

void BgResetVerticalOffsets(void);

void F_080E2BF4(void);

void ClearScreenFade(void);

void F_080E231C(u16 x) {
    u32 v;
    v = (SysState_[0x1F0] & ~0x3F) | 0x1F;
    SysState_[0x1F0] = v;
    REG_BLDCNT = x;
    REG_BLDY = (v << 26) >> 26;
}
