#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
extern const u8 ui_deck_sort_icons[];

/* loads the icons of the sort orders the list has, side by side */
void LoadSortIcons(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i <= 11; i++) {
        if (CardListData.unk_E18C >> i & 1) {
            u16 tile = count * 2;

            LoadTiles2D((u8 *)&OBJ_VRAM + (tile + 160) * 32, ui_deck_sort_icons + i * 64, 2, 1);
            LoadTiles2D((u8 *)&OBJ_VRAM + (tile + 192) * 32, ui_deck_sort_icons + 0x300 + i * 64, 2, 1);
            count++;
        }
    }
}
