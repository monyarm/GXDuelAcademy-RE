#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

/* draws the parts of the box that slides in from the right */
void DrawSlidingBox(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        AddOamEntry(POSITION(DuelFieldState.frames + 0x1D8, i * 32 + 32), OBJ_16x32,
                    OBJ_TILE(i * 128 + 28, 1, 0));
        AddOamEntry(POSITION(DuelFieldState.frames + 0x1D8, i == 1 ? 16 : 104), OBJ_32x16, 0x11C);
        AddOamEntry(POSITION(0x108 - DuelFieldState.frames, i == 1 ? 8 : 112), OBJ_32x16, 0x114);
    }
    AddOamEntry(POSITION(DuelFieldState.frames + 0x1E8, 32), OBJ_8x16, OBJ_TILE(0x1E, 1, 0));
}
