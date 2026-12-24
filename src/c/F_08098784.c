#include "global.h"
#include "game/gfx.h"

/* draws the 8 pieces of a text over the whole screen, x pixels in, or that much out again */
void F_08098784(u16 x, u16 leaving) {
    u16 column = x >> 5;
    s32 i;

    if (leaving) {
        for (i = column; i <= 7; i++) {
            s32 left = i * 32 - x + 512;

            AddOamEntry(SCREEN_POSITION(left, 145), OBJ_32x16, i * 4 + 0x3C0);
        }
    } else {
        if (x & 31) column++;
        for (i = 0; i < column; i++) {
            s32 left = -x + i * 32 + 240;

            AddOamEntry(SCREEN_POSITION(left, 145), OBJ_32x16, i * 4 + 0x3C0);
        }
    }
}
