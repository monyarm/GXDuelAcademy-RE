#include "global.h"
#include "game/card_list_tiles.h"
#include "structs/TextState.h"
#include "structs/CardListScreen.h"
void CopySheetDigit(const u8 *src, void *dst, u32 width, u32 index);
extern const u8 ui_deck_command_arrows[];
extern const u8 ui_deck_edit_commands[];

/* one after the other */
void LoadListMenuPictures(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i <= 15; i++) {
        if (HAS_BIT(CardListScreen.menu_entries, i)) {
            if ((u32)i <= 1)
                CopySheetDigit(ui_deck_command_arrows,
                               OBJ_TILE_ADDRESS(LIST_TILE_BOX_PICTURES + (u16)(count * 3)), 8, i);
            else
                CopySheetDigit(ui_deck_edit_commands,
                               OBJ_TILE_ADDRESS(LIST_TILE_BOX_PICTURES + (u16)(count * 3)), 32, i);
            count++;
        }
    }
    CardListScreen.menu_entry_count = count;
}
