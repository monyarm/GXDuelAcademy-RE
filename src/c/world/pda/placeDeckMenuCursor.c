#include "global.h"
#include "structs/CardListScreen.h"

void F_080B0FB4(void);
void DrawDeckMenuBubble(u32 entry, u32 position);

void PlaceDeckMenuCursor(void) {
    u16 row = 0;
    s32 i;

    F_080B0FB4();
    for (i = 0; i < 16; i++) {
        if (HAS_BIT(CardListScreen.menu_entries, i)) {
            if (CardListScreen.menu_entry == i) {
                DrawDeckMenuBubble(CardListScreen.menu_entry, (row * 24 + 36) | 48 << 16);
                return;
            }
            row++;
        }
    }
}
