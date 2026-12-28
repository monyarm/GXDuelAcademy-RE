#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutTimedDuelList(void) {
    s32 faded_out;
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        DrawTimedDuelList();
        faded_out = 0;
    } else {
        faded_out = 1;
    }
    return faded_out;
}
