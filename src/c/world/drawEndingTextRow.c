#include "global.h"

/* the screen map of a line of text (30x2 tiles) at a row, or an empty line; and an empty row below */
void DrawEndingTextRow(s32 row, s32 line, u16 blank) {
    u16 *map = (u16 *)BG_MAP(31) + (u16)row * BG_MAP_WIDTH;
    u16 tile = line * 60 + 1;
    s32 x, y;

    for (y = 0; y < 2; y++) {
        for (x = 0; x < SCREEN_TILE_WIDTH; x++) map[x] = blank ? 0 : tile++;
        row++;
        if (row >= BG_MAP_HEIGHT) {
            map = (u16 *)BG_MAP(31);
            row = 0;
        } else {
            map += BG_MAP_WIDTH;
        }
    }
    for (x = 0; x < SCREEN_TILE_WIDTH; x++) map[x] = 0;
}
