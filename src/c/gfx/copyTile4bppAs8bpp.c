#include "global.h"
#include "game/gfx.h"

/* a tile of 16 colors as one of 256, in palette `bank`; flips: those of a map entry */
void CopyTile4bppAs8bpp(u16 *out, const u16 *tile, u16 bank, u16 flips) {
    u16 pixels[32];
    u8 *pixel = (u8 *)pixels;
    s32 i, j;

    bank &= 15;
    FastClearMemory(pixels, sizeof(pixels));
    for (i = 0; i < 16; i++) {
        u16 four = *tile++;

        for (j = 0; j < 4; j++) {
            u8 color = four >> (j * 4) & 15;

            if (color) color |= bank << 4;
            *pixel++ = color;
        }
    }
    for (i = 0; i < 8; i++) {
        for (j = 0; j < 4; j++) {
            u16 x = j;
            u16 y = i;

            if (flips & SCREEN_HFLIP) x = 3 - j;
            if (flips & SCREEN_VFLIP) y = 7 - i;
            *out++ = pixels[y * 4 + x];
        }
    }
}
