#include "global.h"
#include "game/text.h"

s32 DrawCardDetailStatTexts(u16 card) {
    s32 row, column;
    u16 *map = BG_MAP_CELL(3, 0, 16);
    u16 tile = 0x21E;
    s32 value = FindStatText(card);

    if (value == -1) return 0;
    InitTextCanvas(14, 2);
    DrawStatTexts(value);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0x1E), 0);
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 13; column++) map[column] = tile++;
        map += 32;
    }
}
