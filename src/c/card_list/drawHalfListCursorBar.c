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

    AddOamEntry(x | line * 8 << 16, OBJ_32x16, 0x1B60);
    for (i = 0; i < 2; i++) AddOamEntry((x + (i + 1) * 32) | line * 8 << 16, OBJ_32x16, 0x1B61);
    AddOamEntry((x + (i + 1) * 32) | line * 8 << 16, OBJ_16x16, 0x1B64);
}
