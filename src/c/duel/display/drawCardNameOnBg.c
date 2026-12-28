#include "global.h"
#include "game/text.h"

void DrawCardNameOnBg(u16 card) {
    u16 *map = BG_MAP_CELL(3, 0, 1);
    u16 tile = 0x202;
    s32 row, column;

    InitTextCanvas(14, 2);
    DrawCardName(card);
    CopyTextToBg(BG_TILE_ADDRESS(2, 2), 0);
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 13; column++) map[column] = tile++;
        map += 32;
    }
}
