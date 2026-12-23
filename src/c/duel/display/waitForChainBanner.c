#include "global.h"
#include "structs/ChainBanner.h"
#include "structs/SysState.h"

/* shows the chain banner for 65 frames, or until A or B is pressed or R is held */
s32 WaitForChainBanner(void) {
    if (ChainBanner.frames++ > 64 || SysState.keys_pressed & (KEY_A | KEY_B) || SysState.keys_held & KEY_R)
        return 1;
    return 0;
}
