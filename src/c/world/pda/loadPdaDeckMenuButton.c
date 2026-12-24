#include "global.h"
#include "structs/CardListScreen.h"

extern const u8 ui_pda_deck_menu_buttons[];
void LoadTiles2D(void *dst, const void *src, u32 width, u32 height);

void LoadPdaDeckMenuButton(u16 entry) {
    const u8 *src = ui_pda_deck_menu_buttons;

    src += entry * 768;
    CardListScreen.button_copy++;
    LoadTiles2D((u8 *)&OBJ_VRAM + ((u16)(CardListScreen.button_copy * 2) * 32 + 20) * 32, src, 12, 2);
}
