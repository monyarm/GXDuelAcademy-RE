#include "global.h"
#include "game/gfx.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

void DrawPackListArrows(void) {
    u16 frame = (SysState.vblank_count >> 4) % 3u;

    if (PackOpening.unk_17A4_25 != 2) AddOamEntry(POSITION(1, 68), OBJ_8x8, OBJ_TILE(0x2B8 + frame, 2, 3));
    if (PackOpening.unk_17A4_25 != 1)
        AddFlippedOamEntry(POSITION(54, 68), OBJ_8x8, OBJ_TILE(0x2B8 + frame, 2, 3), OBJ_ATTR1_HFLIP);
}
