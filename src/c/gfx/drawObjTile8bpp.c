#include "global.h"

void SetObjPixel8bpp(s32 x, s32 y, u8 color, u16 tile);

void DrawObjTile8bpp(u32 position, u16 to, const u8 *pixels, u8 palette) {
    u16 x = position;
    u16 y = HIGH_HALF(position);
    s32 row, column;

    for (row = 0; row < 8; row++) {
        for (column = 0; column < 4; column++) {
            u8 color;

            if (*pixels & 15) {
                color = (palette << 4) | (*pixels & 15);
                SetObjPixel8bpp(x + column * 2, y + row, color, to);
            }
            color = *pixels & 0xF0;
            if (color) {
                color = palette << 4 | color >> 4;
                SetObjPixel8bpp(x + column * 2 + 1, y + row, color, to);
            }
            pixels++;
        }
    }
}
