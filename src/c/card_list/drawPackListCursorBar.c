#include "global.h"
#include "game/gfx.h"

void DrawPackListCursorBar(u16 row) {
    s32 line = row * 2 + 4;
    s32 y = line * 8;
    s32 i;

    AddOamEntry(POSITION(64, y), OBJ_32x16, OBJ_TILE(0x360, 2, 1));
    for (i = 0; i < 4; i++) AddOamEntry(POSITION((i + 1) * 32 + 64, y), OBJ_32x16, OBJ_TILE(0x361, 2, 1));
    AddOamEntry(POSITION((i + 1) * 32 + 64, y), OBJ_8x16, OBJ_TILE(0x365, 2, 1));
}
