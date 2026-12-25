#include "global.h"

void FillDuelRecordTextMap(void) {
    s32 row;
    u16 *map;
    s32 column;
    u16 tile;

    map = BG_MAP_CELL(2, 2, 3);
    tile = 330;
    for (row = 0; row <= 12; row++) {
        for (column = 0; column <= 10; column++) map[column] = tile++;
        map += 32;
    }
}
