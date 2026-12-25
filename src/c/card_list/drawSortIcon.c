#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListData.h"

extern const u8 ui_deck_sort_icons[][64]; /* the lower halves follow 12 pictures later */

void DrawSortIcon(void) {
    u32 group = CardListData.lists[CardListData.active_list].group;
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    const u8 *icon = ui_deck_sort_icons[list->group_orders[group]];

    LoadTiles2D(OBJ_TILE_ADDRESS(LIST_TILE_SORT_ICON), icon, 2, 1);
    icon += 12 * 64;
    LoadTiles2D(OBJ_TILE_ADDRESS(LIST_TILE_SORT_ICON + 32), icon, 2, 1);
}
