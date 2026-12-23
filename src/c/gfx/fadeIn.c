#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* lightens the screen by some steps; 1 once it is fully shown */
s32 FadeIn(s32 speed) {
    if (SysState.fade > speed) SysState.fade -= speed;
    else SysState.fade = 0;
    if (SysState.fade != 0) {
        REG_BLDY = SysState.fade;
        REG_BLDCNT = 0x3FFF;
        return 0;
    }
    ClearScreenFade();
    return 1;
}
