#include "global.h"
#include "structs/ScreenWork.h"

/* the map of the rows' text: 8 rows of 24 tiles in the tiles of 9 rows */
void FillRowTextMap(void) {
    u16 *map = BG_MAP_CELL(0, 17, 3);
    u16 tile = CALENDAR_SCREEN->text_top * 12;
    s32 x, y;

    for (y = 0; y < 16; y++) {
        for (x = 0; x < 12; x++) {
            tile %= 216u;
            *map++ = tile++ + 0x1BE;
        }
        map += 20;
    }
}
