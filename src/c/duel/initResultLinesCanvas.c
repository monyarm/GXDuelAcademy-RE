#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

/* two rows under the numbers of a result */
void InitResultLinesCanvas(void) {
#if REGION_JP /* the order picks the registers */
    s32 row, column;
    u16 *map;
#else
    u16 *map;
    s32 row, column;
#endif
    u16 tile;

    map = BG_MAP_CELL(0, 2, 2);
    tile = 136;
    for (row = 0; row <= 4; row++) {
        for (column = 0; column <= 26; column++) map[column] = tile++;
        map += 32;
    }
    InitTextCanvas(27, 5);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
}
