#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u32 flip);

/* the arrow right of the entered digits, in 4 frames */
void DrawPasswordArrow(void) {
    u32 frame = SysState.vblank_count >> 3 & 3;

    AddFlippedOamEntry(SCREEN_POSITION(195, 51), OBJ_16x8, OBJ_TILE(frame * 2 + 200, 1, 3), 0x1000);
}
