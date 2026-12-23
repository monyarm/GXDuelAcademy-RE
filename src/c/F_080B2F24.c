#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "game/text.h"

void F_080B2F24(u16 list) {
    s32 x;
    TextState.large = 1;
    InitTextCanvasClip(29, 2, 1, 12);
    switch (CardListScreen.unk_180C_1) {
        case 1:
            x = (112 - GetTextWidth(str_there_are_no_cards)) / 2 + 1;
            break;
        case 3:
            x = (152 - GetTextWidth(str_there_are_no_cards)) / 2 + 1;
            break;
        default:
            x = (232 - GetTextWidth(str_there_are_no_cards)) / 2;
            break;
    }
    DrawText(x, 3, TEXT_OUTLINE | CARD_LIST_TEXT_BLACK, str_there_are_no_cards);
    DrawText(x, 3, CARD_LIST_TEXT_WHITE, str_there_are_no_cards);
    if (list == 1) {
        CopyTextToBg((u8 *)&VRAM + 0xE240, 0);
        F_080B2D54();
    } else {
        CopyTextToBg((u8 *)&VRAM + 0xB6C0, 0);
        F_080B2BC0();
    }
}
