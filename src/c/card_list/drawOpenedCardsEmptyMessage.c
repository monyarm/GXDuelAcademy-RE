#include "global.h"
#include "game/text.h"
#include "strings/system_string.h"

void DrawOpenedCardsEmptyMessage(u16 list) {
    s32 width;

    TextState.large = 1;
    InitTextCanvasClip(29, 2, 1, 12);
    width = GetTextWidth(str_there_are_no_cards);
    DrawText((168 - width) / 2 + 65, 3, TEXT_OUTLINE | 1, str_there_are_no_cards);
    DrawText((168 - width) / 2 + 65, 3, 15, str_there_are_no_cards);
    if (list == 1) {
        CopyTextToBg(BG_TILE_ADDRESS(3, 0x112), 0);
        PlaceSecondListNames();
    } else {
        CopyTextToBg(BG_TILE_ADDRESS(2, 0x1B6), 0);
        PlaceFirstListNames();
    }
}
