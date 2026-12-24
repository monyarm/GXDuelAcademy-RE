#include "global.h"
#include "game/gfx.h"

/* the mark on a day something happens on */
void MarkCalendarDay(s32 column, s32 row) {
    AddOamEntry(column * 13 + 17 | (row * 19 + 48) << 16, OBJ_8x8, OBJ_TILE(0x284, 1, 10));
}
