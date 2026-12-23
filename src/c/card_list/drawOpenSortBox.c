#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B7790(u32 x, u32 y);
void F_080AE5A8(u32, u32 entry, u32 position);

/* draws the open box of sort orders, with the name of the chosen one above it */
void DrawOpenSortBox(void) {
    u16 column = 0;
    s32 i;
    s32 top = 72;

    for (i = 0; i < 12; i++) {
        s32 shown = CardListData.unk_E18C >> i & 1;

        if (shown) {
            if (i == CardListScreen.unk_1820_10) {
                F_080B7790(column * 16 + 23, top - 1);
                F_080AE5A8(3, CardListScreen.unk_1820_10, SCREEN_POSITION(column * 16 + 32, 48));
            }
            AddOamEntry((column * 16 + 24) | top << 16, 0x40, (column * 2 + 160) | 0x2400);
            AddOamEntry((column * 16 + 24) | (top - 8) << 16, 0x8080, 0x4421);
            column++;
        }
    }
    AddOamEntry((top - 8) << 16 | 16, 0x8040, 0x4420);
    AddOamEntry((column * 16 + 24) | (top - 8) << 16, 0x8040, 0x442B);
}
