#include "global.h"

/* writes a picture of width | height << 8 tiles into a 32 tiles wide map, going on in the next map below row 31 */
void DrawTilesOnTallMap(u16 row, u16 size, u16 *map, u16 tile) {
    u8 width = size;
    u8 height = HIGH_BYTE(size);
    s32 x, y;

    for (y = 0; y < height; y++) {
        for (x = 0; x < width; x++) {
            s32 line = y + row;
            u16 *target = map;

            if (line > 31) {
                target += 0x800;
                line -= 32;
            }
            target[(u16)(line << 5 | x)] = tile++;
        }
    }
}
