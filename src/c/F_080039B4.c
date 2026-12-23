#include "global.h"
#include "structs/SaveData.h"

s32 F_080039B4(void) {
    s32 v0;
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        v0 = 0;
    } else {
        REG_DISPCNT = 57599 & REG_DISPCNT;
        v0 = 1;
    }
    return v0;
}
