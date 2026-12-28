#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutDebugDuel(void) {
    s32 done;
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        done = 0;
    } else {
        REG_DISPCNT = 0;
        done = 1;
    }
    return done;
}
