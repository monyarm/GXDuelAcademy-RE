#include "global.h"
#include "structs/SaveData.h"

s32 F_080C93C8(void) {
    s32 v0;
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        DrawTimedDuelList();
        v0 = 0;
    } else {
        v0 = 1;
    }
    return v0;
}
