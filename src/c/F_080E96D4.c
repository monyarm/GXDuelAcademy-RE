#include "global.h"
#include "structs/SaveData.h"

s32 F_080E96D4(void) {
    F_080EB120();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
