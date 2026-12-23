#include "global.h"
#include "structs/CardListData.h"

void AddOamEntry(u32 position, u32 attr, u16 tile);

/* draws the box of sort orders, 2 * `width` pixels an entry */
void DrawSortOrderBox(u16 width) {
    s32 pitch = width * 2;
    s32 y = 72;
    u16 count = 0;
    s32 i, x;
    u16 place;

    for (i = 0; i < 12; i++)
        if (CardListData.unk_E18C >> i & 1) count++;
    x = pitch * (count - 1) + 24;
    AddOamEntry((x + 16) | (y - 8) << 16, 0x8040, 0x442B);
    place = count - 1;
    for (i = 11; i >= 0; i--) {
        if (CardListData.unk_E18C >> i & 1) {
            AddOamEntry(x | y << 16, 0x40, (place * 2 + 160) | 0x3400);
            AddOamEntry(x | (y - 8) << 16, 0x8080, 0x4421);
            x -= pitch;
            place--;
        }
    }
    AddOamEntry(16 | (y - 8) << 16, 0x8040, 0x4420);
}
