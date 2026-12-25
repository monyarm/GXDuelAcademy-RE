#include "global.h"

/* 0 (the list alone) to 4 (the popup alone) */
void SetPopupBlend(s32 level) {
    u16 weight = level * 4;

    REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDALPHA = BLEND_WEIGHTS(weight, BLEND_FULL - weight);
}
