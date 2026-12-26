#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/Tutorial.h"

void DrawTutorialTextArrow(void) {
    u32 row = HIGH_BYTE(Tutorial.text_end);
    s32 y = row * 14 + 44;
    s32 x = (u8)Tutorial.text_end * 6 + 85;

    AddOamEntry(POSITION(x, row > 3 ? row * 14 + 40 : y), OBJ_8x8,
                OBJ_TILE((SysState.vblank_count & 12) / 4 + 314, 1, 5));
}
