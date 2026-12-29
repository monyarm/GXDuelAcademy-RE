#include "global.h"

void FillPdaCalendarMapsSwapped(void) {
    s32 row, column;
    u16 *cell;

    cell = BG_MAP_CELL(3, 15, 0);
    for (row = 0; row < 20; row++) {
        for (column = 0; column < 15; column++) *cell++ = 0;
        cell += 32 - 15;
    }
    cell = BG_MAP_CELL(3, 0, 0);
    for (row = 0; row < 20; row++) {
        for (column = 0; column < 15; column++) *cell++ = 2;
        cell += 32 - 15;
    }
}
