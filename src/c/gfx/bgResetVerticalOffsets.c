#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");
void F_080E2B98(s32 start, s32 end);

void BgResetVerticalOffsets(void) {
    REG_BG0VOFS = 0;
    REG_BG1VOFS = 0;
    REG_BG2VOFS = 0;
    REG_BG3VOFS = 0;
}

void F_080E2BF4(void);

void ClearScreenFade(void);

void F_080E231C(u16 x);
