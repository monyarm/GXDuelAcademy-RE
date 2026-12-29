#include "global.h"
#include "game/glyph_tiles.h"

/* draws a row of a glyph on up to three tiles beside each other */
void DrawGlyphRowOnTiles(u32 *first_tile, s32 x, s32 shift, const u16 *glyph, u32 color) {
    u32 *tiles = first_tile;
    u32 bits = (u32)(*glyph << 16) >> x << shift;
    s32 i, column;

    for (i = 0; i < 3; i++) {
        u32 pixels = 0, mask = 0;
        u32 line = *tiles;
        u32 *next = tiles + 8;

        for (column = 0; column < 8; column++) {
            pixels >>= 4;
            mask >>= 4;
            if (bits & 0x80000000) {
                pixels |= color << 28;
                mask |= 0xF0000000;
            }
            bits <<= 1;
        }

        *tiles = (line & ~mask) | pixels;
        tiles = next;
    }
}
