#include "global.h"

extern struct
{
    u8 unk_0[0x20];
    u16 frames_left;
} MapBand;

void F_080ED120(void) {
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F1F;
    REG_WIN0H = 240;
    REG_WIN0V = 0x1818;
    REG_DISPCNT |= DISPCNT_WIN0;
    REG_BLDCNT = 0x3FFF;
    REG_BLDY = 0;
    REG_BLDALPHA = 16;
    MapBand.frames_left = 30;
}
