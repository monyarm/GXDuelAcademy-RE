#include "global.h"
#include "structs/CardListScreen.h"

void DrawListBoxCursor(s32 x, s32 y);
void DrawNameBubble(u32, u32 entry, u32 position);

void DrawListMenuCursor(void) {
    u16 row = 0;
    s32 y = 67, i;

    for (i = 0; i < 16; i++) {
        if (HAS_BIT(CardListScreen.menu_entries, i)) {
            if (CardListScreen.menu_entry == i) {
                if (CardListScreen.has_menu_halves && i == 0 && CardListScreen.lower_menu_half) y += 24;
                DrawListBoxCursor(row * 24 + 23, y);
                break;
            }
            row++;
        }
    }
    DrawNameBubble(1, CardListScreen.menu_entry, POSITION(row * 24 + 36, 48));
}
