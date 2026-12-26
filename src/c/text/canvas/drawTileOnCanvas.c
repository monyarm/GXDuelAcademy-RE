#include "global.h"
#include "structs/TextState.h"

void CopyData(void *dst, const void *src, u32 size);

/* an 8x8 tile of 16 colors on the canvas of 256; its palette goes to the BG palettes from
   `color` on */
void DrawTileOnCanvas(u32 position, u16 color, const u16 *tile, const void *palette) {
    u16 x = position;
    s32 y = HIGH_HALF(position);
    u16 row, half, i;

    if (tile == NULL || palette == NULL) return;
    color &= 0xF0;
    CopyData((u16 *)&PLTT + color, palette, 32);
    for (row = 0; row < 8; row++) {
        for (half = 0; half < 2; tile++, half++) {
            u16 pixels = *tile;

            for (i = 0; i < 4; i++) {
                s32 pixel = pixels >> (i * 4) & 0xF;

                if (pixel != 0) {
                    u8 *canvas = TextState.pixels;
                    s32 left = x + i + half * 4;
                    s32 top = y + row;
                    s32 place = (left & 7) + (top & 7) * 8;

                    place += ((left >> 3) + TextState.width * (top >> 3)) * 64;
                    canvas[place] = pixel | color;
                }
            }
        }
    }
}
