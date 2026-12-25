#include "global.h"
#include "game/gfx.h"

/* a box of three 64x64 OBJs, which comes up from the bottom in 8 frames */
void RaiseTrunkBox(u16 frame) {
    s32 y, i, height;

    y = 48;
    if (frame <= 7) {
        y = 112;
        y *= frame;
        height = y >> 3;
        y = 160 - height;
    }
    for (i = 0; i < 3; i++) AddOamEntry(POSITION(24 + i * 64, y), OBJ_64x64, (u16)((i * 8 + 0x120) | 0x5000));
}
