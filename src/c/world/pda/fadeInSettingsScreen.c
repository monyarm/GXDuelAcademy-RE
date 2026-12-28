#include "global.h"
#include "structs/SaveData.h"

s32 FadeInSettingsScreen(void) {
    s32 done;
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 0) {
        done = 0;
    } else {
        REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG1) | BLDCNT_BOT(BLDCNT_BG2 | BLDCNT_OBJ);
        REG_BLDALPHA = BLDALPHA_BUILD(8, 8);
        REG_DISPCNT |= DISPCNT_BG1;
        done = 1;
    }
    return done;
}
