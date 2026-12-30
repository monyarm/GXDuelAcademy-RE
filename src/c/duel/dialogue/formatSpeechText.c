#include "global.h"
#include "structs/TextState.h"
#include "game/outlined_text.h"
#include "structs/DuelFieldState.h"

/* the page: 4 lines of 24 half-width characters */
#define LINES      4
#define COLUMNS    24
#define LINE_WIDTH (COLUMNS * 6)

/* the letter at `next` would be the first past the last line */
#define PAGE_IS_FULL(next) (row > LINES - 1 || (row == LINES - 1 && column == (next)))

#define NEW_LINE() \
    x = 2;         \
    y += 14;       \
    column = 0;    \
    row++

/* a page of what a duelist says (RunDuelistSpeech), in the format of DrawTutorialText: up to its end (#k; #r also
   clears it) or that of the text. #n starts a line, $f12 changes who talks, $t03 their picture, $F1203 both; @0 to @6
   and @F choose the color. */
void FormatSpeechText(const u8 *text) {
    s32 column = (u8)DuelFieldState.text_end;
    s32 row = HIGH_BYTE(DuelFieldState.text_end);
    s32 x = column * 6 + 2;
    s32 y = row * 14 + 2;
    s32 color = DuelFieldState.text_color;
    s32 number;
    s32 length;
#if !REGION_JP
    s32 after_space = 0;
    const u8 *end;
#endif

    InitTextCanvas(18, 8);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DuelFieldState.text_revealing = 1;
    while (*text != 0) {
        switch (*text) {
            case '#':
                text++;
                switch (*text) {
                    case 'n':
                        if (column > 0) {
                            NEW_LINE();
                        }
                        break;
                    case 'r':
                        DuelFieldState.text_break = 1;
                        /* fall through */
                    case 'k':
                        DuelFieldState.text_page_done = 1;
                        DuelFieldState.text_pos = text + 1;
                        DuelFieldState.text_end = HALFWORD(column, row);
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
                        if (number != (DuelFieldState.speaker & SPEAKER_DUELIST)) {
                            FORGET_SPEAKER_PORTRAIT();
                            SET_SPEAKER_DUELIST(number);
                        }
                        break;
                    case 'F':
                        text++;
                        number = (*text - '0') * 10;
                        number += *++text - '0';
                        FORGET_SPEAKER_PORTRAIT();
                        SET_SPEAKER_DUELIST(number);
                        text++;
                        number = (*text - '0') * 10;
                        number += *++text - '0';
                        SET_SPEAKER_PICTURE(number);
                        break;
                    case 't':
                        text++;
                        number = (*text - '0') * 10;
                        number += *++text - '0';
                        if (number != DuelFieldState.speaker >> 8) {
                            FORGET_SPEAKER_PORTRAIT();
                            SET_SPEAKER_PICTURE(number);
                        }
                        break;
                }
                break;
            case 0:
                DuelFieldState.text_page_done = 1;
                DuelFieldState.text_ended = 1;
                break;
            case '\n':
                NEW_LINE();
                break;
            case '@':
#if !REGION_JP
                if (text[-1] == ' ') after_space = 1;
#endif
                color = OutlinedTextColor(text[1]);
                DuelFieldState.text_color = color;
                text++;
#if !REGION_JP
                if (text[1] == ' ' && after_space) text++;
                after_space = 0;
#endif
                break;
            default:
                if ((s8)*text >= 0) {
                    if (*text == ' ' && column == 0) break;
                    length = GetAsciiWordLength(text);
#if !REGION_JP
                    end = text + length;
                    if (end[-1] == '.' && end[0] == '"') length++; /* the closing quote stays on the line */
#endif
                    if (x + length * 6 >= LINE_WIDTH + REGION_JP) {
                        NEW_LINE();
                    }
                    if (PAGE_IS_FULL(COLUMNS + 1)) {
                        DuelFieldState.text_break = 1;
                        DuelFieldState.text_page_done = 1;
                        DuelFieldState.text_pos = text;
                        DuelFieldState.text_end = HALFWORD(column, row);
                        return;
                    }
                    DrawAsciiGlyph(*text, x, y, TEXT_OUTLINE | 0xC0B);
                    DrawAsciiGlyph(*text, x, y, color | 0xC00);
                    x += 6;
                    column++;
                    if (x + 6 >= LINE_WIDTH) {
                        NEW_LINE();
                    }
                } else {
                    u32 code = SJIS_CODE(text);
                    const u8 *at = text + 2;
                    u32 next;

                    while (*at == '@') at += 2;
                    next = SJIS_CODE(at);
                    if (x + 24 >= LINE_WIDTH && (IsLineStartForbidden(next) || IsLineEndForbidden(code))) {
                        NEW_LINE();
                    }
                    if (x + 12 >= LINE_WIDTH) {
                        NEW_LINE();
                    }
                    if (PAGE_IS_FULL(COLUMNS - 1)) {
                        DuelFieldState.text_break = 1;
                        DuelFieldState.text_page_done = 1;
                        DuelFieldState.text_pos = text;
                        DuelFieldState.text_end = HALFWORD(column, row);
                        return;
                    }
                    DrawSjisGlyph(code, x, y, TEXT_OUTLINE | 0xC0B);
                    DrawSjisGlyph(code, x, y, color | 0xC00);
                    x += 12;
                    column += 2;
                    if (x + 12 >= LINE_WIDTH) {
                        NEW_LINE();
                    }
                    text++;
                }
                break;
        }
        text++;
    }
    DuelFieldState.text_pos = text;
    DuelFieldState.text_end = HALFWORD(column, row);
    DuelFieldState.text_page_done = 1;
    DuelFieldState.text_ended = 1;
}
