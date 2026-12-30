#include "global.h"
#include "game/glyph_tiles.h"

/* the last digit at `position` */
void DrawHexOnMap(u16 tile, u16 position, u32 color, u16 value) {
    s32 width = font_desc_width[1][TextState.large];
    s32 x = LOW_BYTE(position);
    s32 y = HIGH_BYTE(position);

    do {
        s32 digit = value & 15;

        if (digit <= 9) DrawAsciiGlyphOnMap(tile, GLYPH_POSITION(x, y), color, digit + '0');
        else DrawAsciiGlyphOnMap(tile, GLYPH_POSITION(x, y), color, digit - 10 + 'A');
        x -= width;
        value >>= 4;
    } while (value);
}

void MapTextStub(void) {
    s32 i;

    for (i = 7; i >= 0; i--);
}
