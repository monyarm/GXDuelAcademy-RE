#include "global.h"
#include "structs/TextState.h"
#include "game/glyph_row.h"

/* draws a row of a glyph, a bit per pixel */
void DrawGlyphRow(u16 bits, s32 x, s32 y, s32 color) {
    s32 column = x & 7;
    s32 line = y & 7;
    s32 tile_x = x >> 3;
    s32 tile_y = y >> 3;
    s32 i;
    u8 *pixel;
    u16 bit = 0x8000;

    if (TextState.pixels_4bpp) {
        DRAW_GLYPH_ROW(16, bits & bit, bit >>= 1, PUT_CANVAS_PIXEL_4BPP)
    } else {
        DRAW_GLYPH_ROW(16, bits & bit, bit >>= 1, PUT_CANVAS_PIXEL_8BPP)
    }
}
