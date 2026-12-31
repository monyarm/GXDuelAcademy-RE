#include "global.h"

void FastClearMemory(void *dst, u32 size);

/*
 * Draws an 8x8 tile of 8 bits a pixel at a pixel position on tiles that are `width` tiles wide, shrunk to
 * `scale` percent (pixel n goes to n * scale / 100). Color 0 stays clear.
 */
void DrawScaledTileOn8bpp(u8 *tiles, u16 x, u16 y, const u8 (*picture)[8], u16 width, u16 palette,
                          u16 scale) {
    u8 canvas[16 * 16];
    s32 i, j, k;
    s32 count;
    u16 *to = (u16 *)tiles;
    s32 column = x / 8;
    s32 row = y / 8;
    u16 left = x % 8;
    u16 top = y % 8;

    FastClearMemory(canvas, sizeof(canvas));
    count = 8;
    for (j = 0; j <= count - 1; j++) {
        u16 at_y = j * scale / 100 + top;

        for (k = 0; k < 8; k++) {
            u16 at_x = k * scale / 100 + left;
            u16 pixel;

            if ((pixel = picture[j][k]) != 0) canvas[at_y * 16 + at_x] = palette * 16 + pixel;
        }
    }
    /* the four tiles that the position touches */
    to += (row * width + column) * 32;
    for (i = 0; i < 4; i++) {
        u16 right = i & 1;
        u16 down = i >> 1;

        for (j = 0; j < 8; j++) {
            u16 line = down * 8 + j;

            for (k = 0; k < 4; k++) {
                u16 at = right * 4 + k;
                u16 pair = *to;
                u16 a = canvas[line * 16 + at * 2];
                u16 b = canvas[line * 16 + at * 2 + 1];

                if (a == 0) a = LOW_BYTE(pair);
                if (b == 0) b = HIGH_BYTE(pair);
                *to++ = a | b << 8;
            }
        }
        if (i == 1) to = (u16 *)(tiles + ((row + 1) * width + column) * 64);
    }
}
