#include "global.h"
#include "structs/CardListScreen.h"

extern u8 ui_deck_edit_commands[];

void CopySheetDigit(u8 *tiles, u8 *dst, u32 size, u32);
void LoadListButton(u32, u32);

void F_080B195C(void) {
    s32 i;

    for (i = 0; i < 4; i++) {
        u8 *dst = (u8 *)&OBJ_VRAM + 0x1400 + (u16)(i * 3) * 32;

        CopySheetDigit(ui_deck_edit_commands, dst, 32, (u16)(17 + i));
    }
    LoadListButton(2, CardListScreen.unk_180C_5);
    CardListScreen.unk_1820_10 = CardListScreen.unk_180C_5;
}
