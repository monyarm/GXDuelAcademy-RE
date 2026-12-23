#include "global.h"
#include "structs/SysState.h"
#include "game/fade.h"

/* blends the first target into the second one; 1 once it is gone */
s32 FadeOutBlend(s32 speed, u16 control) {
    REG_BLDCNT = control;
    if (SysState.fade < (u32)FADE_STEPS) {
        SysState.fade += speed;
        if (SysState.fade > (u32)FADE_STEPS) SysState.fade = FADE_STEPS;
    }
    REG_BLDALPHA = (SysState.fade << 8) + FADE_STEPS - SysState.fade;
    if (SysState.fade < (u32)FADE_STEPS) return 0;
    return 1;
}
