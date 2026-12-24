#include "global.h"
#include "structs/SaveData.h"

s32 F_080C8B08(void) {
    DrawTimedDuelList();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
