#include "global.h"
#include "game/gfx.h"

void MarkCalendarDay(s32 column, s32 row) {
    AddOamEntry(POSITION(column * 13 + 17, row * 19 + 48), OBJ_8x8, OBJ_TILE(0x284, 1, 10));
}
