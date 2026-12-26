#include "global.h"
#include "game/glyph_tiles.h"

/* the last digit at `position` */
void DrawDecimalOnMap(u16 tile, u16 position, u32 color, s32 value) {
    s32 width = font_desc_width[1][TextState.large];
    s32 x = LOW_BYTE(position);
    s32 y = HIGH_BYTE(position);
    s32 negative = 0;

    if (value < 0) {
        negative = 1;
        value = -value;
    }
    do {
        s32 digit = value % 10;

        DrawAsciiGlyphOnMap(tile, GLYPH_POSITION(x, y), color, digit + '0');
        x -= width;
        value /= 10;
    } while (value);
    if (negative) DrawAsciiGlyphOnMap(tile, GLYPH_POSITION(x, y), color, '-');
}
