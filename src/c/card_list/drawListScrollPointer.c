#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void AddOamEntry(u32 position, u32 attr, u16 tile);

/* draws the pointer of the list's scroll bar at row `row` of `rows`, with the letters beside it */
void DrawListScrollPointer(u16 row, u16 rows) {
    s32 x;
    u16 y = row * 76 / rows;

    y += 29;
    y += 76 / (rows * 2);
    x = CardListScreen.unk_180C_1 == 1 && CardListData.unk_E188_15 == 0 ? 110 : 230;
    AddOamEntry((x - 38) | y << 16, 0x4040, 0x4A0);
    AddOamEntry((x - 38) | (y + 8) << 16, 0x4040, 0x4A4);
    AddOamEntry((x - 2) | (y + 4) << 16, 0, 0x4451);
    AddOamEntry((x - 40) | y << 16, 0x4080, 0x46D8);
    AddOamEntry((x - 8) | y << 16, 0x8000, 0x46DC);
}
