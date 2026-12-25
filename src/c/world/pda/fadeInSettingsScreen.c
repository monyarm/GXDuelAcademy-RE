#include "global.h"
#include "structs/SaveData.h"

s32 FadeInSettingsScreen(void) {
    volatile u16 *v0;
    s32 v1;
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 0) {
        v1 = 0;
    } else {
        REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG1) | BLDCNT_BOT(BLDCNT_BG2 | BLDCNT_OBJ);
        REG_BLDALPHA = BLDALPHA_BUILD(8, 8);
        v0 = (u16 *)&REG_DISPCNT;
        *v0 = *v0 | 128 << 2;
        v1 = 1;
    }
    return v1;
}
