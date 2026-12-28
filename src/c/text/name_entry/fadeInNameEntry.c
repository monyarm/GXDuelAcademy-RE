#include "global.h"
#include "structs/SaveData.h"

s32 FadeInNameEntry(void) {
    s32 done;
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 0) {
        done = 0;
    } else {
        REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BLDALPHA = BLDALPHA_BUILD(10, 6);
        done = 1;
    }
    return done;
}
