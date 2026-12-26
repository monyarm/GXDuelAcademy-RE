#include "global.h"

/* the screen map of the two answers; the chosen one gets palette 1 */
void DrawYesNoAnswers(u16 chosen) {
    u16 *map = BG_MAP_CELL(3, 3, 15);
    u16 tile = 0x214;
    s32 x, y;
    u32 palette = chosen == 0 ? 1 : 0;

    for (y = 0; y < 2; y++) {
        for (x = 0; x < 28; x++) *map++ = MAP_TILE(tile++, palette);
        map += 4;
    }
    tile = 0x24C;
    palette = chosen == 1 ? 1 : 0;
    for (y = 0; y < 6; y++) {
        for (x = 0; x < 28; x++) *map++ = MAP_TILE(tile++, palette);
        map += 4;
    }
}
