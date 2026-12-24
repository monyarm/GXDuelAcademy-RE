#include "global.h"
#include "structs/SaveData.h"

s32 FadeInPda(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
