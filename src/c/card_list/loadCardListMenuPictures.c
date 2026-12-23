#include "global.h"
#include "structs/CardListData.h"
#include "structs/MapMenu.h"
#include "structs/CardListScreen.h"

void F_080B0998(const u8 *src, u8 *dst, u16 stride, u16 index);
extern const u8 ui_deck_edit_commands[];

/* loads the pictures of the menu's entries */
void LoadCardListMenuPictures(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i < 16; i++) {
        if (CardListScreen.menu_entries >> i & 1) {
            if (CardListData.unk_E188_11 == 3 && i == 0) {
                F_080B0998(ui_deck_edit_commands, &OBJ_VRAM[0x1400] + (u16)(count * 3) * 32, 32, 21);
            } else {
                F_080B0998(ui_deck_edit_commands, &OBJ_VRAM[0x1400] + (u16)(count * 3) * 32, 32, i);
                if (CardListScreen.unk_1820_14 && i == 0)
                    F_080B0998(ui_deck_edit_commands, &OBJ_VRAM[0x17A0], 32, 16);
            }
            count++;
        }
    }
    CardListScreen.unk_1820_5 = count;
}
