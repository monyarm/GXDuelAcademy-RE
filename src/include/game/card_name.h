#ifndef GAME_CARD_NAME_H
#define GAME_CARD_NAME_H

#include "game/card.h"
#include "game/text.h"
#include "structs/CardStats.h"
#include "structs/TextState.h"

extern const u8 toupper_table[];

/* A card's or Token's name on the text canvas (DrawCardName, DrawTokenName): each macro draws the next letter of
   `name` at `x`, or clears `fits` when it does not fit any more. */
#define NAME_LEFT 13
#ifndef NAME_RIGHT /* define it before for another width */
#define NAME_RIGHT 92
#endif
#ifndef LETTER_WIDTH /* LoadCardInfoGraphics passes the letter, which nothing reads */
#define LETTER_WIDTH(letter) GetCharacterWidth()
#endif

/* those of Spells and Traps have another color */
#define NAME_COLOR(card) (CARD_STATS_RACE(card_stats[card]) <= TYPE_REPTILE ? 8 : 7)

#define DRAW_SJIS_NAME_LETTER(name, x, y, fits, card) \
    {                                                 \
        u16 code = SJIS_CODE(name);                   \
        s32 right = x + GetSjisGlyphWidth(code);      \
                                                      \
        if (right <= NAME_RIGHT) {                    \
            s32 color = NAME_COLOR(card);             \
                                                      \
            DrawSjisGlyph(code, x, y, color);         \
            x = right;                                \
        } else fits = 0;                              \
        name += 2;                                    \
    }

/* small letters are capitals of the smaller font */
#define DRAW_ASCII_NAME_LETTER(name, x, y, fits, card) \
    {                                                  \
        s32 right;                                     \
                                                       \
        if (toupper_table[letter] != letter) {         \
            letter = toupper_table[letter];            \
            TextState.large = 0;                       \
            SELECT_FONT_GLYPHS();                      \
            y = 2;                                     \
        } else {                                       \
            TextState.large = 1;                       \
            SELECT_FONT_GLYPHS();                      \
            y = 1;                                     \
        }                                              \
        right = x + LETTER_WIDTH(letter);              \
        if (right <= NAME_RIGHT) {                     \
            s32 color = NAME_COLOR(card);              \
                                                       \
            DrawAsciiGlyph(letter, x, y, color);       \
            x = right;                                 \
        } else fits = 0;                               \
        name++;                                        \
    }

#endif
