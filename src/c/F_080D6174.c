#include "global.h"
#include "structs/SaveData.h"

s32 F_080D6174(void) {
    F_080D638C();
    DrawPasswordScreen();
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
