#include "global.h"
#include "game/gfx.h"

/* draws a number with sprites, from x to the left; with zeros in front if asked */
void DrawObjNumber(u32 number, u16 x, u16 y, u16 digits, u16 zeros, u16 palette) {
    s32 i;

    for (i = 0; i < digits; i++) {
        u16 digit = number % 10;

        x -= 7;
        AddOamEntry(x | y << 16, OBJ_8x8, palette << 12 | (digit + 16));
        number /= 10;
        if (number == 0 && !zeros) break;
    }
}
