#include "global.h"
#include "game/event.h"

void F_080A157C(void) {
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F1F;
    REG_WIN0H = 0x7878;
    REG_WIN0V = 0x88A0;
    REG_DISPCNT |= DISPCNT_WIN0;
    REG_BLDCNT = 0x3FC8;
    REG_BLDY = 0;
    UnkRam_03002EC0.frames_left = 20;
}
