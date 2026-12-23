#include "global.h"
#include "game/gfx.h"

void DrawCalendarDays(void);

/* draws the calendar: the month's name in four sprites, and its days */
void DrawCalendar(void) {
    AddOamEntry(SCREEN_POSITION(160, 8), 0x4080, 0x650);
    AddOamEntry(SCREEN_POSITION(192, 8), 0x4080, 0x654);
    AddOamEntry(SCREEN_POSITION(28, 24), 0x4080, 0x640);
    AddOamEntry(SCREEN_POSITION(60, 24), 0x4080, 0x644);
    DrawCalendarDays();
}
