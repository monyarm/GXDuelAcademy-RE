#include "global.h"

void DrawSjisGlyph(u32 glyph, u32 x, u32 y, u32 color);
void DrawAsciiGlyph(u32 glyph, u32 x, u32 y, u32 color);

void DrawShadowedCharacter(u16 is_sjis, u16 glyph, u16 x, u16 y) {
    if (is_sjis) {
        DrawSjisGlyph(glyph, x, y + 1, 15);
        DrawSjisGlyph(glyph, x, y, 7);
    } else {
        DrawAsciiGlyph((u8)glyph, x, y + 1, 15);
        DrawAsciiGlyph((u8)glyph, x, y, 7);
    }
}
