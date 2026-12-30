#include "global.h"

/* "No" and three digits on plate `index`: four plates in a row, each 7 x 3 tiles */
void DrawPuzzlePlateNumber(u16 index) {
    u16 number = index + 1;
    s32 column = index % 4;
    s32 row = index / 4 * (3 * BG_MAP_WIDTH * 2);
    u32 plate = column * (7 * 2) + row;
    u16 *digit;
    s32 i;

    plate += (u32)BG_MAP_CELL(1, 1, 7);
    ((u16 *)plate)[1] = MAP_TILE(12, 3);
    ((u16 *)plate)[2] = MAP_TILE(13, 3);
    digit = (u16 *)plate + 5;
    for (i = 0; i < 3; i++) {
        *digit = MAP_TILE(number % 10 + 2, 3);
        number /= 10;
        digit--;
    }
}
