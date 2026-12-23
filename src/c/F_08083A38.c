#include "global.h"

s32 F_08083A38(void) {
    s32 v0;
    if (FadeOutToWhite(1) == 0) {
        v0 = 0;
    } else {
        REG_DISPCNT = 132 << 6;
        PlayMusic(15, (u32)&REG_DISPCNT, 132 << 6);
        v0 = 1;
    }
    return v0;
}
