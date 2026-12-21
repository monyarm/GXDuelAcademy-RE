#include "global.h"
#include "structs/SysState.h"

extern u8 SysState_[] asm("SysState");

void BgResetVerticalOffsets(void) {
    REG_BG0VOFS = 0;
    REG_BG1VOFS = 0;
    REG_BG2VOFS = 0;
    REG_BG3VOFS = 0;
}
