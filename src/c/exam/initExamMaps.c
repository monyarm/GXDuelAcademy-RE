#include "global.h"

void InitExamMaps(void) {
    u16 *map = BG_MAP_CELL(14, 0, 1);
    u16 cell = 0;
    u32 width = 30, height = 20, x, y;

    for (y = 0; y < height; y++) {
        for (x = 0; x < width; x++) *map++ = cell;
        map += 32 - width;
    }
    map = (u16 *)BG_MAP(15);
    cell = 0;
    for (y = 0; y < 32; y++)
        for (x = 0; x < 32; x++) *map++ = cell;
}
