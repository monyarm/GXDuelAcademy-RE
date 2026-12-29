#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void DrawTextClipped(u16 x, u16 y, TextColor16 color, const u8 *text) {
    s32 left = x, top = y;
    while (*text) {
        u16 code = TEXT_CODE(text);
        s32 width;

        width = IS_ASCII(text) ? GetCharacterWidth() : GetSjisGlyphWidth();
        if (left + width > TextState.wrap_width) return;
        if (IS_ASCII(text)) {
            DrawAsciiGlyph(*text, left, top, color);
            text++;
        } else {
            DrawSjisGlyph(code, left, top, color);
            text += 2;
        }
        left += width;
    }
}
