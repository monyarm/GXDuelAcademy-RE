#include "global.h"
#include "structs/SaveData.h"

s32 F_080D8280(void) {
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
