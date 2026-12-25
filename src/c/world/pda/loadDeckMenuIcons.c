#include "global.h"
#include "structs/TextState.h"
#include "structs/CardListScreen.h"

extern const u8 ui_pda_deck_menu_icons[];

void CopySheetDigit(const void *icons, void *vram, u32 tiles, u32 icon);

void LoadDeckMenuIcons(void) {
    u16 count = 0;
    s32 entry;

    for (entry = 0; entry < 3; entry++) {
        if ((CardListScreen.menu_entries >> entry) & 1) {
            CopySheetDigit(ui_pda_deck_menu_icons, (u8 *)&OBJ_VRAM + 0x1400 + (u16)(count * 3) * 32, 12,
                           entry);
            count++;
        }
    }
    CardListScreen.menu_entry_count = count;
}
