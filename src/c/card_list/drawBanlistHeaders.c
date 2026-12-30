#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/TextState.h"

#define TITLE_TILE 6
#define GROUP_TILE 0x29E

#define DRAW_HEADER(columns, first, text)                       \
    width = columns;                                            \
    TextState.large = 1;                                        \
    InitTextCanvas(columns, 2);                                 \
    DrawText(10, 3, TEXT_OUTLINE | CARD_LIST_TEXT_WHITE, text); \
    DrawText(10, 3, CARD_LIST_TEXT_BLACK, text);                \
    CopyTextToBg(BG_TILE_ADDRESS(2, first), 0)

/* the headings of the list of forbidden and limited cards: which of its three groups is shown, and with `all` its
   title */
void DrawBanlistHeaders(u16 all) {
    const char *text;
    u16 *cell;
    u32 tile;
    s32 width, i;

    if (all) {
        FastClearMemory(CardListScreen.bg_maps[1][0], sizeof(CardListScreen.bg_maps[1][0]) * 2);
        DRAW_HEADER(32, TITLE_TILE, str_current_forbidden_limited_card_list);
        cell = CardListScreen.bg_maps[1][0];
        PUT_TITLE_CELLS(cell, TITLE_TILE);
    }
    switch (CardListData.lists[0].group) {
        case 0:
            text = str_forbidden_cards;
            break;
        case 1:
            text = str_limited_cards;
            break;
        case 2:
            text = str_semi_limited_cards;
            break;
        default:
            return;
    }
    DRAW_HEADER(16, GROUP_TILE, text);
    FastClearMemory(CardListScreen.bg_maps[1][2], sizeof(CardListScreen.bg_maps[1][2]) * 2);
    cell = CardListScreen.bg_maps[1][2];
    PUT_TITLE_CELLS(cell, GROUP_TILE);
}
