#include "global.h"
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
        if (CardListScreen.menu_entries >> i & 1) {
            if ((u32)i <= 1)
                CopySheetDigit(ui_deck_command_arrows, (u8 *)&OBJ_VRAM + 0x1400 + (u16)(count * 3) * 32, 8,
                               i);
            else
                CopySheetDigit(ui_deck_edit_commands, (u8 *)&OBJ_VRAM + 0x1400 + (u16)(count * 3) * 32, 32,
                               i);
            count++;
        }
    }
    CardListScreen.menu_entry_count = count;
}
