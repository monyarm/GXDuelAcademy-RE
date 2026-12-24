#include "global.h"
#include "game/gfx.h"

void DrawCalendarDays(void);

/* draws the calendar: the month's name in four sprites, and its days */
void DrawCalendar(void) {
    AddOamEntry(SCREEN_POSITION(160, 8), OBJ_32x16, OBJ_TILE(0x250, 1, 0));
    AddOamEntry(SCREEN_POSITION(192, 8), OBJ_32x16, OBJ_TILE(0x254, 1, 0));
    AddOamEntry(SCREEN_POSITION(28, 24), OBJ_32x16, OBJ_TILE(0x240, 1, 0));
    AddOamEntry(SCREEN_POSITION(60, 24), OBJ_32x16, OBJ_TILE(0x244, 1, 0));
    DrawCalendarDays();
}
