#ifndef GAME_STAT_TEXT_H
#define GAME_STAT_TEXT_H

#include "global.h"
#include "structs/CardStatText.h"

/* the small font of ATK and DEF: the digits, the labels, then what some cards have in place of a number */
enum StatGlyph
{
    STAT_GLYPH_ATK = 10, /* in two parts */
    STAT_GLYPH_DEF = 12,
    STAT_GLYPH_QUESTION_MARK = 14,
    STAT_GLYPH_X = 15,
};

extern const u8 stat_font[][8];
void DrawDebugGlyph(const u8 *glyph, u32 x, u32 y, u32 color);
s32 StringLength(const char *text);

/* where the last digit of each stands */
#define ATK_RIGHT 54
#define DEF_RIGHT 92

/* define it before for another color */
#ifndef STAT_COLOR
#define STAT_COLOR TEXT_DARK_GRAY
#endif

#define DRAW_STAT_GLYPH(glyph, x) DrawDebugGlyph(stat_font[glyph], x, 1, STAT_COLOR)

#define DRAW_STAT_LABELS()                   \
    DRAW_STAT_GLYPH(STAT_GLYPH_ATK, 26);     \
    DRAW_STAT_GLYPH(STAT_GLYPH_ATK + 1, 34); \
    DRAW_STAT_GLYPH(STAT_GLYPH_DEF, 64);     \
    DRAW_STAT_GLYPH(STAT_GLYPH_DEF + 1, 72)

/* a number of up to four digits, from its last one on */
#define DRAW_STAT(value, right)                                                     \
    for (i = 0; i < 4; i++) {                                                       \
        if (i == 0 || (value) != 0) DRAW_STAT_GLYPH((value) % 10, (right) - i * 4); \
        (value) /= 10;                                                              \
    }

/* the `length` characters that end at `text` */
#define DRAW_STAT_TEXT(right)                     \
    for (i = 0; i < length; i++) {                \
        s32 glyph;                                \
                                                  \
        switch (*text) {                          \
            default:                              \
                glyph = (*text - '0') % 10;       \
                break;                            \
            case '?':                             \
                glyph = STAT_GLYPH_QUESTION_MARK; \
                break;                            \
            case 'X':                             \
                glyph = STAT_GLYPH_X;             \
                break;                            \
        }                                         \
        DRAW_STAT_GLYPH(glyph, (right) - i * 4);  \
        text--;                                   \
    }

/* the texts of a card without numbers */
#define DRAW_STAT_TEXTS(record)                                                  \
    length = StringLength(card_stat_text[record].atk);                           \
    text = card_stat_text[record].atk;                                           \
    text += length - 1;                                                          \
    DRAW_STAT_TEXT(ATK_RIGHT)                                                    \
    length = StringLength(card_stat_text[record].def);                           \
    text = card_stat_text[record].def;                                           \
    text += length - 1;                                                          \
    text += length - 1; /* twice: only right for a text of one character, "?" */ \
    DRAW_STAT_TEXT(DEF_RIGHT)

#endif
