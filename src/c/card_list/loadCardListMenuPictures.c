#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void CopySheetDigit(const u8 *src, u8 *dst, u16 stride, u16 index);
extern const u8 ui_deck_edit_commands[];

void LoadCardListMenuPictures(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i < 16; i++) {
        if (HAS_BIT(CardListScreen.menu_entries, i)) {
            if (CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR && i == 0) {
                CopySheetDigit(ui_deck_edit_commands, &OBJ_VRAM[0x1400] + (u16)(count * 3) * 32, 32, 21);
            } else {
                CopySheetDigit(ui_deck_edit_commands, &OBJ_VRAM[0x1400] + (u16)(count * 3) * 32, 32, i);
                if (CardListScreen.has_menu_halves && i == 0)
                    CopySheetDigit(ui_deck_edit_commands, OBJ_TILE_ADDRESS(189), 32, 16);
            }
            count++;
        }
    }
    CardListScreen.menu_entry_count = count;
}
