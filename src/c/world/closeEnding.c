#include "global.h"

s32 CloseEnding(void) {
    FadeOutMusic();
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}
