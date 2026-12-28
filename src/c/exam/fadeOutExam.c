#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutExam(void) {
    u16 done;
    done = FadeOut(SAVE_ANIMATION_SPEED + 1);
    if (done == 1) {
        REG_DISPCNT = 0;
        FadeOutMusic();
    }
    return done;
}
