#include "global.h"
#include "structs/TextState.h"
#include "game/text_wrap.h"

/* the size of a text of half-width letters: width, height in the high half */
u32 MeasureAsciiText(s32 first_x, s32 first_y, u16 color, const char *text) {
    s32 line_height = font_desc_height[1][TextState.large];
    s32 x = first_x, y = first_y, left = first_x;
    u32 previous = 0;

    TextState.right = 0;
    TextState.bottom = 0;
    while (*text != 0) {
        s32 width;

        switch (*text) {
            case '\n':
            case '\r':
                x = left;
                y += TextState.line_gap + line_height;
            case '\t':
                text++;
                break;
        }
        if (TextState.wrap) {
            s32 wraps = 0;

            if (x + GetAsciiWordLength(text) > TextState.wrap_width && previous <= 63) wraps = 1;
            if (x + GetCharacterWidth(*text) > TextState.wrap_width) wraps = 1;
            if (wraps) {
                x = left;
                y += TextState.line_gap + line_height;
            }
        }
        if (TextState.clip && y + line_height > TextState.wrap_height)
            return HALVES(TextState.right, TextState.bottom);
        if (TextState.wrap && x == left)
            while (*text == ' ') text++;
        width = GetCharacterWidth(*text);
        if (TextState.right < x + width) TextState.right = x + width;
        if (TextState.bottom < y + line_height) TextState.bottom = y + line_height;
        x += width;
        previous = *text++;
    }
    return HALVES(TextState.right, TextState.bottom);
}
