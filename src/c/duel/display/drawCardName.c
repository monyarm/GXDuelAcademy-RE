#include "global.h"
#include "structs/TextState.h"
#include "game/card_name.h"
#include "structs/CardDetailScreen.h"

extern const u32 card_name_offsets_lookup[], card_name_offsets_jp[];

/* a card's name on the text canvas; what does not fit is left out */
void DrawCardName(u16 card) {
    s32 x = NAME_LEFT, y = 1;

    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    if (IS_JAPANESE_ROM()) {
        const u8 *name;
        s32 fits;

        if (CardDetailScreen.timer_shown) name = card_names + card_name_offsets_lookup[card];
        else if (CardDetailScreen.japanese_names) name = card_names_jp + card_name_offsets_jp[card];
        else name = card_names + card_name_offsets_lookup[card];
        fits = 1;
        while (*name != 0 && fits) DRAW_SJIS_NAME_LETTER(name, x, y, fits, card)
    } else {
        const u8 *name;
        s32 fits;

        name = card_names + card_name_offsets_lookup[card];
        fits = 1;
        while (*name != 0 && fits) {
            u8 letter = *name;

            /* the US and EU ROMs have some SJIS characters in English names */
            if (!REGION_JP && !IS_ASCII(name)) DRAW_SJIS_NAME_LETTER(name, x, y, fits, card)
            else DRAW_ASCII_NAME_LETTER(name, x, y, fits, card)
        }
    }
}
