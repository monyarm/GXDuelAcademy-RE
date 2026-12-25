#include "global.h"
#include "game/gfx.h"

/* from x to the left; with zeros in front if asked */
void DrawObjNumber(u32 number, u16 x, u16 y, u16 digits, u16 zeros, u16 palette) {
    s32 i;

    for (i = 0; i < digits; i++) {
        u16 digit = number % 10;

        x -= 7;
        AddOamEntry(POSITION(x, y), OBJ_8x8, OBJ_TILE(digit + 16, 0, palette));
        number /= 10;
        if (number == 0 && !zeros) break;
    }
}
