#include "global.h"
#include "game/card_list_tiles.h"
#include "structs/CardListScreen.h"

extern u8 ui_deck_edit_commands[];

void CopySheetDigit(u8 *tiles, u8 *dst, u32 size, u32);
void LoadListButton(u32, u32);

void InitDeckPartBox(void) {
    s32 i;

    for (i = 0; i < 4; i++) {
        u8 *dst = OBJ_TILE_ADDRESS(LIST_TILE_BOX_PICTURES + (u16)(i * 3));

        CopySheetDigit(ui_deck_edit_commands, dst, 32, (u16)(17 + i));
    }
    LoadListButton(2, CardListScreen.deck_part);
    CardListScreen.box_choice = CardListScreen.deck_part;
}
