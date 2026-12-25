#include "global.h"
#include "structs/SaveData.h"

#define PLATE_COLUMN(place) ((place) & 3)
#define PLATE_ROW(place)    ((place) >> 2)
#define PLATE_TILE_DIGIT    2 /* the digits 0 to 9 */
#define PLATE_TILE_NUMBER   12

/* "No." and the three digits of a duel's number on its plate, four plates in a row */
void DrawTimedDuelNumber(u16 duel, u16 place) {
    u16 *map = BG_MAP_CELL(1, 0, 0);
    u16 number = duel + 1;
    u16 column = PLATE_COLUMN(place);
    u16 row = PLATE_ROW(place);
    u32 open = SaveData.timed_duels[duel].open;
    u32 palette = 3;
    u32 color;
    u16 *digit;
    s32 i;

    if (!open) palette = 4;
    map += (row * 3 + 6) * 32;
    map += column * 7 + 1;
    map[1] = MAP_TILE(PLATE_TILE_NUMBER, palette);
    map[2] = MAP_TILE(PLATE_TILE_NUMBER + 1, palette);
    color = MAP_TILE(0, palette);
    digit = &map[5];
    for (i = 2; i >= 0; i--) {
        *digit = number % 10u + PLATE_TILE_DIGIT | color;
        number = number / 10u;
        digit--;
    }
}
