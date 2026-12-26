#include "global.h"
#include "structs/TextState.h"

/* copies a screen map (size: height << 8 | width) into a BG of two maps on top of each other, from a row on */
void CopyMapToTallMap(u16 row, u16 size, u16 *map, const u16 *cells, u8 palette) {
    s32 width = LOW_BYTE(size);
    s32 height = HIGH_BYTE(size);
    s32 i, j;

    for (i = 0; i < height; i++)
        for (j = 0; j < width; j++) {
            s32 y = i + row;
            u16 *part = map;

            if (y > 31) {
                part += 0x800;
                y -= 32;
            }
            part[(u16)(y * 32 | j)] = MAP_TILE(*cells++, palette);
        }
}
