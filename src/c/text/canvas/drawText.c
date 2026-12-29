#include "global.h"
#include "structs/TextState.h"
#include "game/text_wrap.h"

extern const s32 font_desc_height[];

/* draws a text with its line breaks and colors; returns its length */
s32 DrawText(s32 first_x, s32 first_y, TextColor16 color, const char *text) {
    s32 line_height = font_desc_height[TextState.large];
    s32 x = first_x, y = first_y, left = first_x;
    const char *start = text;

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
                        color = (color & 0xFFF0) | (next & 15);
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
        continue;

    draw:
        width = IS_ASCII(text) ? ASCII_WIDTH : WIDE_WIDTH;
        if (TextState.wrap) {
            if (MustWrap(text, x, code, next)) {
                x = left;
                y += line_height + TextState.line_gap;
            }
            if (x == left) {
                s32 skip = 0;

                while (*text == ' ') text++;
                switch (*text) {
                    case '\t':
                    case '\n':
                    case '\r':
                    case '@':
                        skip = 1;
                        break;
                }
                if (skip == 1) continue;
            }
        }
        if (HIGH_BYTE(color) & HIGH_BYTE(TEXT_SHADOW) && (color & 15) <= 6u) {
            u16 shadow = (color & 0xFFF7) | 8;

            if (IS_ASCII(text)) DrawAsciiGlyph(*text, x + 1, y + 1, shadow);
            else DrawSjisGlyph(code, x + 1, y + 1, shadow);
        }
        if (IS_ASCII(text)) {
            DrawAsciiGlyph(*text, x, y, color);
            text++;
        } else {
            DrawSjisGlyph(code, x, y, color);
            text += 2;
        }
        if (TextState.right < x + width) TextState.right = x + width;
        if (TextState.bottom < y + line_height) TextState.bottom = y + line_height;
        x += width;
    }
    return text - start;
}
