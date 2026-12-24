#include "global.h"
#include "game/gfx.h"

/* above and below the cursor's row, while the list goes on there; the Japanese arrows are narrower */
void DrawListScrollArrows(u16 top, u16 row, u16 count) {
    s32 line = row * 2 + 4;
    s32 y = line * 8;
    s32 entry = top + row;

    if (entry > 0) {
        AddOamEntry(112 | (y - 8) << 16, OBJ_16x8, 0x1698);
        if (!REGION_JP) AddOamEntry(128 | (y - 8) << 16, OBJ_32x8, 0x169A);
    }
    if (entry < count - 1) {
        AddOamEntry(112 | (y + 16) << 16, OBJ_16x8, 0x16B8);
        if (!REGION_JP) AddOamEntry(128 | (y + 16) << 16, OBJ_32x8, 0x16BA);
    }
}
