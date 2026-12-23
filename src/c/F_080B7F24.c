#include "global.h"
#include "structs/SaveData.h"

s32 F_080B7F24(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
