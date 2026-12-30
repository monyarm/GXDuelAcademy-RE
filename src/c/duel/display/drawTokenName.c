#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "game/text.h"
#include "structs/CardStats.h"

u8 *GetTokenName(u16 token);
u8 *GetTokenNameKana(u16 token);

extern const u8 toupper_table[];

#define RIGHT_EDGE 92

/* a Token's name on the text canvas; what does not fit is left out. The Latin small letters are capitals of the
   smaller font. */
void DrawTokenName(u16 token) {
    s32 x = 13, y = 1;
    const u8 *name;

    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    if (IS_JAPANESE_ROM()) {
        s32 fits;

        name = GetTokenName(token);
        fits = 1;
        if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) name = GetTokenNameKana(token);
        while (*name != 0 && fits) {
            u16 code = SJIS_CODE(name);
            s32 right = x + GetSjisGlyphWidth(code);

            if (right <= RIGHT_EDGE) {
                s32 color = CARD_STATS_RACE(card_stats[token]) <= 20 ? 8 : 7;

                DrawSjisGlyph(code, x, y, color);
                x = right;
            } else fits = 0;
            name += 2;
        }
    } else {
        s32 fits;

        name = GetTokenName(token);
        fits = 1;
        TextState.large = 1;
        SELECT_FONT_GLYPHS();
        while (*name != 0 && fits) {
            u8 letter = *name;
            s32 right;

            if (toupper_table[letter] != letter) {
                letter = toupper_table[letter];
                TextState.large = 0;
                SELECT_FONT_GLYPHS();
                y = 2;
            } else {
                TextState.large = 1;
                SELECT_FONT_GLYPHS();
                y = 1;
            }
            right = x + GetCharacterWidth();
            if (right <= RIGHT_EDGE) {
                s32 color = CARD_STATS_RACE(card_stats[token]) <= 20 ? 8 : 7;

                DrawAsciiGlyph(letter, x, y, color);
                x = right;
            } else fits = 0;
            name++;
        }
    }
}
