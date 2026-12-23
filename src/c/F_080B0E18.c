#include "global.h"
#include "structs/CardListScreen.h"

void F_080B0D7C(s32 y, s32 x);
void F_080AE5A8(u32, u32 entry, u32 position);

/* draws the cursor and the text of the chosen entry of the card list's menu */
void F_080B0E18(void) {
    u16 row = 0;
    s32 x = 67, i;

    for (i = 0; i < 16; i++) {
        if (CardListScreen.menu_entries >> i & 1) {
            if (CardListScreen.menu_entry == i) {
                if (CardListScreen.unk_1820_14 && i == 0 && CardListScreen.unk_1820_15) x += 24;
                F_080B0D7C(row * 24 + 23, x);
                break;
            }
            row++;
        }
    }
    F_080AE5A8(1, CardListScreen.menu_entry, (row * 24 + 36) | 48 << 16);
}
