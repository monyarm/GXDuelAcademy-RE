#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"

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
    AddOamEntry((x + 16) | (y - 8) << 16, OBJ_8x32, OBJ_TILE(0x2B, 1, 4));
    place = count - 1;
    for (i = 11; i >= 0; i--) {
        if (CardListData.unk_E18C >> i & 1) {
            AddOamEntry(x | y << 16, OBJ_16x16, (place * 2 + 160) | 0x3400);
            AddOamEntry(x | (y - 8) << 16, OBJ_16x32, OBJ_TILE(0x21, 1, 4));
            x -= pitch;
            place--;
        }
    }
    AddOamEntry(16 | (y - 8) << 16, OBJ_8x32, OBJ_TILE(0x20, 1, 4));
}
