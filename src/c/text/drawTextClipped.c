#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

#define IS_ASCII(text) (*(const s8 *)(text) >= 0)
void DrawTextClipped(u16 x, u16 y, TextColor16 color, const u8 *text) {
    s32 left = x, top = y;
    while (*text) {
        u32 raw, code;
        s32 width;
        if (IS_ASCII(text)) raw = *text;
        else raw = SJIS_CODE(text);
        code = raw;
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
