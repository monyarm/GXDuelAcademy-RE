#include "global.h"
#include "game/card_name.h"
#include "structs/SaveData.h"

u8 *GetTokenName(u16 token);
u8 *GetTokenNameKana(u16 token);

/* a Token's name on the text canvas; what does not fit is left out */
void DrawTokenName(u16 token) {
    s32 x = NAME_LEFT, y = 1;
    const u8 *name;

    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    if (IS_JAPANESE_ROM()) {
        s32 fits;

        name = GetTokenName(token);
        fits = 1;
        if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) name = GetTokenNameKana(token);
        while (*name != 0 && fits) DRAW_SJIS_NAME_LETTER(name, x, y, fits, token)
    } else {
        s32 fits;

        name = GetTokenName(token);
        fits = 1;
        TextState.large = 1;
        SELECT_FONT_GLYPHS();
        while (*name != 0 && fits) {
            u8 letter = *name;

            DRAW_ASCII_NAME_LETTER(name, x, y, fits, token)
        }
    }
}
