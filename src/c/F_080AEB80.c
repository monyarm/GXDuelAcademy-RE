#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void AddOamEntry(u32 position, u32 shape, u32 tile);

/* draws the cursor on card `index` of the list, 7 cards in a row when two lists are shown, else 14 */
void F_080AEB80(u16 index) {
    u32 x, y;

    if (CardListScreen.unk_180C_1 == 1) {
        x = (u16)(index % 7u) * 16;
        y = (u16)(index / 7u) * 16 + 32;
        if (CardListData.unk_E188_15 == 1) x += 120;
    } else {
        x = (u16)(index % 14u) * 16 + 8;
        y = (u16)(index / 14u) * 16 + 32;
    }
    AddOamEntry(x | y << 16, 0x8000, 0x1B60);
    AddOamEntry((x + 8) | y << 16, 0x8000, 0x1B65);
}
