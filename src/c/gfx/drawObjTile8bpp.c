#include "global.h"

void SetObjPixel8bpp(s32 x, s32 y, u8 color, u16 tile);

void DrawObjTile8bpp(u32 position, u16 to, const u8 *pixels, u8 palette) {
    u16 x = position;
    u16 y = HIGH_HALF(position);
    s32 row, column;

    for (row = 0; row < 8; row++) {
        for (column = 0; column < 4; column++) {
            u8 color;

            if (LEFT_PIXEL(*pixels)) {
                color = PALETTE_COLOR(palette, LEFT_PIXEL(*pixels));
                SetObjPixel8bpp(x + column * 2, y + row, color, to);
            }
            color = *pixels & 0xF0;
            if (color) {
                color = PALETTE_COLOR(palette, RIGHT_PIXEL(color));
                SetObjPixel8bpp(x + column * 2 + 1, y + row, color, to);
            }
            pixels++;
        }
    }
}
