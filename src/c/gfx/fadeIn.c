#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* 1 once the screen is fully shown */
s32 FadeIn(s32 speed) {
    if (SysState.fade > speed) SysState.fade -= speed;
    else SysState.fade = 0;
    if (SysState.fade != 0) {
        REG_BLDY = SysState.fade;
        REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) |
                     BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        return 0;
    }
    ClearScreenFade();
    return 1;
}
