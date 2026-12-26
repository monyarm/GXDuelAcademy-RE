#include "global.h"
#include "game/gfx.h"

/* 8 pieces, `x` pixels in, or that much out again */
void DrawFullScreenText(u16 x, u16 leaving) {
    u16 column = x / 32;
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
