#include "global.h"
#include "structs/SysState.h"

/* 1 once the screen is black */
s32 FadeOut(s32 speed) {
    REG_BLDCNT =
        BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    if (SysState.fade <= 30u) {
        SysState.fade += speed;
        if (SysState.fade > 31u) SysState.fade = 31;
    }
    REG_BLDY = SysState.fade;
    if (SysState.fade <= 30u) return 0;
    return 1;
}
