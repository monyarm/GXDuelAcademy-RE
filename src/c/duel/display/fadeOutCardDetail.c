#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutCardDetail(void) {
    s32 faded_out;
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        faded_out = 0;
    } else {
        REG_DISPCNT = 57599 & REG_DISPCNT;
        faded_out = 1;
    }
    return faded_out;
}
