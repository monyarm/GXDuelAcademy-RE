#include "global.h"
#include "game/text.h"
#include "game/card.h"
#include "structs/TextState.h"

s32 DrawTitleTextCopy(u32 x, u32 y, u16 color, const void *text);
s32 DrawTitleText(u32 x, u32 y, u16 color, const void *text);

#define SET_LARGE_FONT(is_ascii)  \
    TextState.ascii = (is_ascii); \
    TextState.large = 1;          \
    SELECT_FONT_GLYPHS()

/* a card's name in both fonts, its number and its id */
void DrawLanguageSelectCard(u16 card) {
    InitTextCanvas(32, 6);
    SET_LARGE_FONT(0);
    DrawTitleTextCopy(1, 1, TEXT_WHITE, EnglishCardName(card));
    SET_LARGE_FONT(1);
    DrawTitleText(2, 18, TEXT_WHITE, EnglishCardName(card));
    SET_LARGE_FONT(0);
    DrawSjisNumber(48, 32, TEXT_WHITE, card);
    DrawSjisNumber(112, 32, TEXT_WHITE, card_number_to_id[card]);
    CopyTextToBg(BG_TILE_ADDRESS(1, 16), TEXT_DARK_BLUE);
}
