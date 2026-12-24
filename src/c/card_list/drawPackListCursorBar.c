#include "global.h"
#include "game/gfx.h"

void DrawPackListCursorBar(u16 row) {
    s32 line = row * 2 + 4;
    s32 y = line * 8;
    s32 i;

    AddOamEntry(64 | y << 16, OBJ_32x16, 0x1B60);
    for (i = 0; i < 4; i++) AddOamEntry((i + 1) * 32 + 64 | y << 16, OBJ_32x16, 0x1B61);
    AddOamEntry((i + 1) * 32 + 64 | y << 16, OBJ_8x16, 0x1B65);
}
