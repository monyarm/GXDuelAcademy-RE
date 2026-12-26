#include "global.h"

/* puts the pixels that are not transparent into the colors from `color` on */
#define MOVE_COLORS(pixels)                      \
    if ((pixels) & 0xFF00) pixels += color << 8; \
    if ((pixels) & 0xFF) pixels += color

/* a picture of 16 colors: {u16 palettes, u16 pad[3], colors, u16 tiles, u16 pad[3], tiles, u16 cells, u16 pad[3],
   cells}, drawn as one of 256 colors from `color` on */
void LoadPicture4bppAs8bpp(u16 place, u16 color, u16 tile, const u8 *picture) {
    const u16 *tile_count = (const u16 *)(picture + (8 + *(const u16 *)picture * 2));
    const vu16 *tiles = (const u16 *)(picture + (16 + *(const u16 *)picture * 2));
    u16 *out = (u16 *)BG_TILE_ADDRESS(1, tile);
    const u16 *cell_count = (const u16 *)((const u8 *)tiles + *tile_count * 32);
    const u16 *cells = cell_count + 4;
    u16 *map;
    u16 i;

    for (i = 0; i < *tile_count * 16; i++) {
        u16 pixels = *tiles;
        u16 left = (LOW_BYTE(pixels) & 15) | (LOW_BYTE(pixels) & 0xF0) << 4;
        u8 high = HIGH_BYTE(pixels);
        u16 right = HALFWORD(LEFT_PIXEL(high), RIGHT_PIXEL(high));

        MOVE_COLORS(left);
        *out++ = left;
        MOVE_COLORS(right);
        *out++ = right;
        tiles++;
    }
    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 cell = at & 63;

        at &= 0xFF00;
        map = (u16 *)&VRAM;
        cell |= at >> 3;
        cell += place;
        *(map + cell) = (entry & 0xFFF) + tile / 2;
    }
}
