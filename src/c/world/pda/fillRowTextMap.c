#include "global.h"
#include "structs/ScreenWork.h"

/* the map of the rows' text: 8 rows of 24 tiles in the tiles of 9 rows */
void FillRowTextMap(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0xE2);
    u16 tile = ROW_LIST_SCREEN->top_row * 12;
    s32 x, y;

    for (y = 0; y < 16; y++) {
        for (x = 0; x < 12; x++) {
            tile %= 216u;
            *map++ = tile++ + 0x1BE;
        }
        map += 20;
    }
}
