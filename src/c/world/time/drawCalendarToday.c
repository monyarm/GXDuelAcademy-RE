#include "global.h"

void AddBlendedOamEntry(u32 position, u32 size, u32 tile);

void DrawCalendarToday(s32 column, s32 row) {
    s32 x = column * 13 + 14;
    s32 y = row * 19;

    AddBlendedOamEntry(POSITION(x, y + 38), OBJ_16x16, OBJ_TILE(0x280, 1, 10));
    AddBlendedOamEntry(POSITION(x, y + 54), OBJ_16x8, OBJ_TILE(0x2C0, 1, 10));
}
