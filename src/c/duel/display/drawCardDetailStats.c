#include "global.h"
#include "game/text.h"

void DrawCardDetailStats(u16 atk, u16 def) {
    u16 *map = BG_MAP_CELL(3, 0, 16);
    u16 tile = 0x21E;
    s32 row, column;

    InitTextCanvas(14, 2);
    DrawAtkDef(atk, def);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0x1E), 0);
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 13; column++) map[column] = tile++;
        map += 32;
    }
}
