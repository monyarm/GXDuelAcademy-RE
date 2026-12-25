#include "global.h"
#include "structs/DuelFieldState.h"

void ClearCursorInfo(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0x4AE);
    s32 x, y;

    for (y = 0; y < 2; y++) {
        for (x = 0; x < 7; x++) map[x] = 19;
        map += 32;
    }
    DuelFieldState.flags &= ~FIELD_INFO_STATS_DRAWN;
}
