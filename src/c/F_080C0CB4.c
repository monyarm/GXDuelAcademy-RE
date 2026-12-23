#include "global.h"
#include "structs/CardListScreen.h"

void F_080B0FB4(void);
void F_080C0B00(u32 entry, u32 position);

/* puts the cursor beside the chosen menu entry: the shown entries take one row each */
void F_080C0CB4(void) {
    u16 row = 0;
    s32 i;

    F_080B0FB4();
    for (i = 0; i < 16; i++) {
        if (CardListScreen.menu_entries >> i & 1) {
            if (CardListScreen.menu_entry == i) {
                F_080C0B00(CardListScreen.menu_entry, (row * 24 + 36) | 48 << 16);
                return;
            }
            row++;
        }
    }
}
