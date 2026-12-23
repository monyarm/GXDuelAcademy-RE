#include "global.h"
#include "structs/SysState.h"

/* darkens the screen by some steps; 1 once it is black */
s32 FadeOut(s32 speed) {
    REG_BLDCNT = 0x3FFF;
    if (SysState.fade <= 30u) {
        SysState.fade += speed;
        if (SysState.fade > 31u) SysState.fade = 31;
    }
    REG_BLDY = SysState.fade;
    if (SysState.fade <= 30u) return 0;
    return 1;
}
