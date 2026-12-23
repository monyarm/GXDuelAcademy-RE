#include "global.h"
#include "structs/SysState.h"
#include "game/fade.h"

/* blends the first target back in; 1 once it is fully shown */
s32 FadeInBlend(s32 speed, u16 control) {
    if (SysState.fade > speed) SysState.fade -= speed;
    else SysState.fade = 0;
    if (SysState.fade != 0) {
        REG_BLDALPHA = SysState.fade + ((FADE_STEPS - SysState.fade) << 8);
        REG_BLDCNT = control;
        return 0;
    }
    ClearScreenFade();
    return 1;
}
