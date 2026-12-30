#include "global.h"
#include "game/outlined_text.h"
#include "structs/DuelFieldState.h"

#define LINE_WIDTH (s32)(width * 8)
#define NEW_LINE() \
    x = left;      \
    y += line
/* the width of a character goes along in the second byte of the color; nothing reads it there */
#define OUTLINE ((letter | HIGH_BYTE(TEXT_OUTLINE)) << 8 | 11)

u32 DrawOutlinedWrappedText(s32 left, s32 top, u32 width, u16 cell, const char *text) {
    s32 x = left;
    s32 y = top;
    s32 color = 15;
    s32 letter = LOW_BYTE(cell);
    u32 line = HIGH_BYTE(cell);

    while (*text != 0) {
        if (*text == '\n') {
            NEW_LINE();
        } else if (*text == '@') {
            color = OutlinedTextColor(text[1]);
            text++;
        } else if (!IS_ASCII(text)) {
            u16 code = SJIS_CODE((const u8 *)text);
            u32 next = SJIS_CODE((const u8 *)text + 2);

            if (x + letter * 2 >= LINE_WIDTH && (IsLineStartForbidden(next) || IsLineEndForbidden(code))) {
                NEW_LINE();
            }
            if (x + letter >= LINE_WIDTH) {
                NEW_LINE();
            }
            DrawSjisGlyph(code, x, y, OUTLINE);
            DrawSjisGlyph(code, x, y, letter << 8 | color);
            x += letter;
            text++;
        } else {
            if (x + letter * GetAsciiWordLength(text) / 2 > LINE_WIDTH) {
                NEW_LINE();
            }
            if (*text != ' ') {
                DrawAsciiGlyph(*text, x, y, OUTLINE);
                DrawAsciiGlyph(*text, x, y, letter << 8 | color);
            }
            /* no space at the start of a line */
            if (!(*text == ' ' && x == left)) x += letter / 2;
        }
        text++;
    }
    DuelFieldState.prompt_line_x = x;
    return y;
}
