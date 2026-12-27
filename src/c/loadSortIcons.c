#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
extern const u8 ui_deck_sort_icons[];

/* of the orders the list has, side by side */
void LoadSortIcons(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i <= 11; i++) {
        if (HAS_BIT(CardListData.sort_order_mask, i)) {
            u16 tile = count * 2;

            LoadTiles2D(OBJ_TILE_ADDRESS(tile + 160), ui_deck_sort_icons + i * 64, 2, 1);
            LoadTiles2D(OBJ_TILE_ADDRESS(tile + 192), ui_deck_sort_icons + 0x300 + i * 64, 2, 1);
            count++;
        }
    }
}
