#include "global.h"
#include "structs/TextState.h"
#include "game/text_wrap.h"

/* the size of a text of full-width characters: width, height in the high half */
u32 MeasureSjisText(s32 first_x, s32 first_y, u16 color, const char *text) {
    s32 line_height = font_desc_height[0][TextState.large];
    s32 x = first_x, y = first_y, left = first_x;

    TextState.right = 0;
    TextState.bottom = 0;
    while (*text != 0) {
        u16 code = SJIS_CODE(text);
        u16 next = SJIS_CODE(text + 2);
        s32 width;

        switch (*text) {
            case '\n':
            case '\r':
                x = left;
                y += line_height + TextState.line_gap;
            case '\t':
                text++;
                code = SJIS_CODE(text);
                break;
        }
        if (TextState.wrap) {
            s32 wraps = 0;
            u16 code_width = GetSjisGlyphWidth(code);
            u16 next_width = GetSjisGlyphWidth(next);

            if (x + code_width > TextState.wrap_width) wraps = 1;
            if (x + code_width + next_width > TextState.wrap_width && IsLineStartForbidden(next)) wraps = 1;
            if (wraps) {
                x = left;
                y += line_height + TextState.line_gap;
            }
        }
        if (TextState.clip && y + line_height > TextState.wrap_height)
            return HALVES(TextState.right, TextState.bottom);
        width = GetSjisGlyphWidth(code);
        if (TextState.right < x + width) TextState.right = x + width;
        if (TextState.bottom < y + line_height) TextState.bottom = y + line_height;
        x += width;
        text += 2;
    }
    return HALVES(TextState.right, TextState.bottom);
}
