#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutShop(void) {
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
