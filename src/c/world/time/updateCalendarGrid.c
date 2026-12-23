#include "global.h"
#include "game/calendar.h"
#include "structs/ScreenWork.h"

/* sets the first day of the calendar's grid, five weeks that hold the selected day */
void UpdateCalendarGrid(void) {
    u32 day = DateToDays(CALENDAR_SCREEN->month.year, CALENDAR_SCREEN->month.month, 1);

    CALENDAR_SCREEN->first_day = day;
    CALENDAR_SCREEN->first_day = day - day % 7;
    if (CALENDAR_SCREEN->day > CALENDAR_SCREEN->first_day + 34) CALENDAR_SCREEN->first_day += 7;
    DaysToDate(CALENDAR_SCREEN->first_day, &CALENDAR_SCREEN->first);
}
