#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"

static inline s32 GetListX(void) {
    if (CardListData.active_list == 0) return 0;
    return 120;
}

void DrawHalfListCursorBar(u16 row) {
    s32 line = row * 2 + 4;
    s32 x = GetListX();
    s32 i;

    AddOamEntry(POSITION(x, line * 8), OBJ_32x16, OBJ_TILE(0x360, 2, 1));
    for (i = 0; i < 2; i++)
        AddOamEntry(POSITION(x + (i + 1) * 32, line * 8), OBJ_32x16, OBJ_TILE(0x361, 2, 1));
    AddOamEntry(POSITION(x + (i + 1) * 32, line * 8), OBJ_16x16, OBJ_TILE(0x364, 2, 1));
}
