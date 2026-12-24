#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* draws the pointer of the list's scroll bar at row `row` of `rows`, with the letters beside it */
void DrawListScrollPointer(u16 row, u16 rows) {
    s32 x;
    u16 y = row * 76 / rows;

    y += 29;
    y += 76 / (rows * 2);
    x = CardListScreen.unk_180C_1 == 1 && CardListData.unk_E188_15 == 0 ? 110 : 230;
    AddOamEntry((x - 38) | y << 16, OBJ_32x8, OBJ_TILE(0xA0, 1, 0));
    AddOamEntry((x - 38) | (y + 8) << 16, OBJ_32x8, OBJ_TILE(0xA4, 1, 0));
    AddOamEntry((x - 2) | (y + 4) << 16, OBJ_8x8, OBJ_TILE(0x51, 1, 4));
    AddOamEntry((x - 40) | y << 16, OBJ_32x16, OBJ_TILE(0x2D8, 1, 4));
    AddOamEntry((x - 8) | y << 16, OBJ_8x16, OBJ_TILE(0x2DC, 1, 4));
}
