#include "global.h"
#include "structs/TextState.h"
#include "game/text_wrap.h"

extern const s32 font_desc_height[];

/* the size of a text with its line breaks: width, height in the high half; with `clip` only of the lines that fit */
u32 MeasureTextWithClip(s32 first_x, s32 first_y, u16 color, const char *text, u16 clip) {
    s32 line_height = font_desc_height[TextState.large];
    s32 x = first_x, y = first_y, left = first_x;

    TextState.right = 0;
    TextState.bottom = 0;
    while (*text != 0) {
        u16 code = TEXT_CODE(text);
        u16 next = IS_ASCII(text) ? (TEXT_CODE(text + 1)) : (TEXT_CODE(text + 2));
        s32 width;

        switch (*text) {
            case '\n':
            case '\r':
                x = left;
                y += line_height + TextState.line_gap;
                break;
            case '@':
                switch (next) {
                    case '0' ... '9':
                        text++;
                        break;
                }
                break;
            case '\t':
                break;
            default:
                goto draw;
        }
        text++;
        goto end;

    draw:
        width = IS_ASCII(text) ? ASCII_WIDTH : WIDE_WIDTH;
        if (TextState.wrap) {
            if (MustWrap(text, x, code, next)) {
                x = left;
                y += line_height + TextState.line_gap;
            }
            if (x == left) {
                while (*text == ' ') text++;
            }
        }
        if (IS_ASCII(text)) text++;
        else text += 2;
        if (TextState.right < x + width) TextState.right = x + width;
        if (TextState.bottom < y + line_height) TextState.bottom = y + line_height;
        x += width;
    end:
        if (clip && TextState.bottom > TextState.wrap_height) {
            TextState.bottom -= line_height;
            break;
        }
    }
    return HALVES(TextState.right, TextState.bottom);
}
