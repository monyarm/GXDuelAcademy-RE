#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/Tutorial.h"

s32 GetAsciiWordLength(const u8 *text);
s32 IsLineStartForbidden(u16 code);
s32 IsLineEndForbidden(u16 code);
void DrawAsciiGlyph(u32 character, s32 x, s32 y, u16 color);
void DrawSjisGlyph(u32 code, s32 x, s32 y, u16 color);

/* the page: 4 lines of 24 half-width characters */
#define LINES        4
#define COLUMNS      24
#define LINE_WIDTH   (COLUMNS * 6)
#define PAGE_IS_FULL (row > LINES - 1 || (row == LINES - 1 && column == COLUMNS - 1))

#define NEW_LINE() \
    x = 2;         \
    y += 14;       \
    column = 0;    \
    row++

/* from where the last call ended, up to the end of the page (#k; #r also clears it) or of the text. #n starts a
   line, $f12 changes who talks, $t03 their expression, $F 1 2 both; @0 to @6 and @F choose the color. */
void DrawTutorialText(const u8 *text) {
    s32 column = (u8)Tutorial.text_end;
    s32 row = Tutorial.text_end >> 8;
    s32 x = column * 6 + 2;
    s32 y = row * 14 + 2;
    s32 color = Tutorial.text_color;
    s32 width;
    s32 number;

    InitTextCanvas(18, 8);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    Tutorial.revealing = 1;
    while (*text != 0) {
        switch (*text) {
            case '#':
                text++;
                switch (*text) {
                    case 'n':
                        NEW_LINE();
                        break;
                    case 'r':
                        Tutorial.clear_page = 1;
                        /* fall through */
                    case 'k':
                        Tutorial.page_over = 1;
                        Tutorial.text = text + 1;
                        Tutorial.text_end = (u8)column | (u8)row << 8;
                        return;
                }
                break;
            case '$':
                text++;
                switch (*text) {
                    case 'f':
                        text++;
                        number = (*text - '0') * 10;
                        number += *++text - '0';
                        if (number != TUTORIAL_PORTRAIT) {
                            FORGET_TUTORIAL_PORTRAIT();
                            SET_TUTORIAL_PORTRAIT(number);
                        }
                        break;
                    case 'F':
                        text += 2;
                        number = *text - '0';
                        FORGET_TUTORIAL_PORTRAIT();
                        SET_TUTORIAL_PORTRAIT(number);
                        text += 2;
                        number = *text - '0';
                        SET_TUTORIAL_EXPRESSION(number);
                        break;
                    case 't':
                        text++;
                        number = (*text - '0') * 10;
                        number += *++text - '0';
                        if (number != TUTORIAL_EXPRESSION) {
                            FORGET_TUTORIAL_PORTRAIT();
                            SET_TUTORIAL_EXPRESSION(number);
                        }
                        break;
                }
                break;
            case 0:
                Tutorial.page_over = 1;
                Tutorial.text_over = 1;
                break;
            case '\n':
                NEW_LINE();
                break;
            case '@':
                switch (text[1]) {
                    case '5':
                        color = 10;
                        break;
                    case '6':
                        color = 5;
                        break;
                    case '2':
                        color = 3;
                        break;
                    case '1':
                        color = 8;
                        break;
                    case 'F':
                        color = 7;
                        break;
                    case '0':
                        color = 1;
                        break;
                    default:
                        color = 15;
                        break;
                }
                Tutorial.text_color = color;
                text++;
                break;
            default:
                if ((s8)*text >= 0) {
                    width = 6;
                    if (*text == ' ' && column == 0) break;
                    if (x + GetAsciiWordLength(text) * width > LINE_WIDTH) {
                        NEW_LINE();
                    }
                    if (PAGE_IS_FULL) {
                        Tutorial.clear_page = 1;
                        Tutorial.page_over = 1;
                        Tutorial.text = text;
                        Tutorial.text_end = (u8)column | (u8)row << 8;
                        return;
                    }
                    DrawAsciiGlyph(*text, x, y, TEXT_OUTLINE | 0xC0B);
                    DrawAsciiGlyph(*text, x, y, color | 0xC00);
                    x += width;
                    column++;
                    if (x + width >= LINE_WIDTH) {
                        NEW_LINE();
                    }
                } else {
                    u32 code = text[0] << 8 | text[1];
                    u32 next = text[2] << 8 | text[3];

                    width = 12;
                    if (x + 24 >= LINE_WIDTH && (IsLineStartForbidden(next) || IsLineEndForbidden(code))) {
                        NEW_LINE();
                    }
                    if (x + width >= LINE_WIDTH) {
                        NEW_LINE();
                    }
                    if (PAGE_IS_FULL) {
                        Tutorial.clear_page = 1;
                        Tutorial.page_over = 1;
                        Tutorial.text = text;
                        Tutorial.text_end = (u8)column | (u8)row << 8;
                        return;
                    }
                    DrawSjisGlyph(code, x, y, TEXT_OUTLINE | 0xC0B);
                    DrawSjisGlyph(code, x, y, color | 0xC00);
                    x += width;
                    column += 2;
                    if (x + width >= LINE_WIDTH) {
                        NEW_LINE();
                    }
                    text++;
                }
                break;
        }
        text++;
    }
    Tutorial.text = text;
    Tutorial.text_end = (u8)column | (u8)row << 8;
    Tutorial.page_over = 1;
    Tutorial.text_over = 1;
}
