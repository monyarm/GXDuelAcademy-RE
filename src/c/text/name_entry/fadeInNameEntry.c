#include "global.h"
#include "structs/SaveData.h"

s32 FadeInNameEntry(void) {
    s32 v0;
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 0) {
        v0 = 0;
    } else {
        REG_BLDCNT = 253 << 6;
        REG_BLDALPHA = 1546;
        v0 = 1;
    }
    return v0;
}
