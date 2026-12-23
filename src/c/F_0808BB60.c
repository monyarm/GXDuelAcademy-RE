#include "global.h"
#include "structs/SaveData.h"

s32 F_0808BB60(void) {
    s32 v0;
    F_0808973C();
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        v0 = 0;
    } else {
        BgResetOffsets();
        REG_DISPCNT = 0;
        v0 = 1;
    }
    return v0;
}
