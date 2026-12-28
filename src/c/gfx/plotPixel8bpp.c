#include "global.h"

/* a pixel of the BG tiles at BG_TILE_ADDRESS(1, 0), which VRAM only takes in words; canvas: the first tile (counted in tiles of
   16 colors) | the width in tiles << 16 */
void PlotPixel8bpp(u32 x, u32 y, u8 color, u32 canvas) {
    u16 tile = canvas;
    u8 width = HIGH_HALF(canvas);
    u16 column = x / 8;
    u16 row = y / 8;
    u16 left = x & 7;
    u16 top = y & 7;
    u32 *word;
    u8 bytes[4];
    u32 value;

    word = (u32 *)BG_TILE_ADDRESS(1, tile + column * 2 + width * row * 2);
    word += left / 4;
    word += top * 2;
    value = *word;
    bytes[0] = value;
    bytes[1] = (u16)value >> 8;
    bytes[2] = value >>= 16;
    bytes[3] = HIGH_BYTE(value);
    bytes[left & 3] = color;
    *word = HALVES(bytes[0] | bytes[1] << 8, bytes[2] | bytes[3] << 8);
}
