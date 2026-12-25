#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "game/text.h"

void DrawNoCardsMessage(u16 list) {
    s32 x;
    TextState.large = 1;
    InitTextCanvasClip(29, 2, 1, 12);
    switch (CardListScreen.view) {
        case LIST_VIEW_BOTH:
            x = (112 - GetTextWidth(str_there_are_no_cards)) / 2 + 1;
            break;
        case LIST_VIEW_SMALL_PICTURES:
            x = (152 - GetTextWidth(str_there_are_no_cards)) / 2 + 1;
            break;
        default:
            x = (232 - GetTextWidth(str_there_are_no_cards)) / 2;
            break;
    }
    DrawText(x, 3, TEXT_OUTLINE | CARD_LIST_TEXT_BLACK, str_there_are_no_cards);
    DrawText(x, 3, CARD_LIST_TEXT_WHITE, str_there_are_no_cards);
    if (list == 1) {
        CopyTextToBg(BG_TILE_ADDRESS(3, 0x112), 0);
        PlaceSecondListNames();
    } else {
        CopyTextToBg(BG_TILE_ADDRESS(2, 0x1B6), 0);
        PlaceFirstListNames();
    }
}
