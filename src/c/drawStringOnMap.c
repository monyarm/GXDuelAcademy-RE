#include "global.h"
#include "game/glyph_tiles.h"
#include "game/text.h"

void DrawStringOnMap(u16 tile, u16 position, u32 color, const u8 *text) {
    s32 x = (u8)position;
    s32 y = position >> 8;
    while (*text) {
        if (*(const s8 *)text >= 0) {
            DrawAsciiGlyphOnMap(tile, GLYPH_POSITION(x, y), color, *text);
            x += font_desc_width[1][TextState.large];
            text++;
        } else {
            u32 code = text[0] << 8 | text[1];
            DrawSjisGlyphOnMap(tile, GLYPH_POSITION(x, y), color, FindGlyph(code));
            x += font_desc_width[0][TextState.large];
            text += 2;
        }
    }
}
