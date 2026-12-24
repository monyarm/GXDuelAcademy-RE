#include "global.h"

s32 F_080DBB6C(void) {
    FadeOutMusic();
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}
