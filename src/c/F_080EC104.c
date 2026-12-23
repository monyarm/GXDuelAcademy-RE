#include "global.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"

void F_080EBFF8(s32 map, u32 column, u32 tile, u32 width, u32 count);
s32 Mod(s32, s32);

/* draws the columns of the island map that come into view, where it has scrolled to */
void F_080EC104(void) {
    while (MapScreen.unk_0_4 - MapScreen.drawn_x > 8) {
        s32 column = (MapScreen.drawn_x + 248) >> 3;
        F_080EBFF8(SaveData.period, column, Mod(MapScreen.drawn_x + 248, 256) >> 3, 64, 32);
        MapScreen.drawn_x += 8;
    }
    while (MapScreen.drawn_x * 16 > *(s32 *)&MapScreen) {
        s32 column = (MapScreen.drawn_x - 8) >> 3;
        F_080EBFF8(SaveData.period, column, Mod(MapScreen.drawn_x + 248, 256) >> 3, 64, 32);
        MapScreen.drawn_x -= 8;
    }
}
