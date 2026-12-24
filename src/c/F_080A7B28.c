#include "global.h"
#include "structs/SaveData.h"

s32 F_080A7B28(void) {
    u16 v0;
    v0 = FadeOut(SAVE_ANIMATION_SPEED + 1);
    if (v0 == 1) {
        REG_DISPCNT = 0;
        FadeOutMusic();
    }
    return v0;
}
