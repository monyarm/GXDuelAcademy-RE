#include "global.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"

void DrawMapColumn(s32 map, u32 column, u32 tile, u32 width, u32 count);
s32 Mod(s32, s32);

/* those that come into view, where the map has scrolled to */
void DrawNewMapColumns(void) {
    while (WHOLE_PIXELS(MapScreen.x) - MapScreen.drawn_x > 8) {
        s32 column = (MapScreen.drawn_x + 248) >> 3;
        DrawMapColumn(SaveData.period, column, Mod(MapScreen.drawn_x + 248, 256) >> 3, 64, 32);
        MapScreen.drawn_x += 8;
    }
    while (MapScreen.drawn_x * 16 > MapScreen.x) {
        s32 column = (MapScreen.drawn_x - 8) >> 3;
        DrawMapColumn(SaveData.period, column, Mod(MapScreen.drawn_x + 248, 256) >> 3, 64, 32);
        MapScreen.drawn_x -= 8;
    }
}
