#include "global.h"
#include "structs/Date.h"
#include "structs/ScreenWork.h"

#define SAME_DATE(a, b) ((a).year == (b).year && (a).month == (b).month && (a).day == (b).day)

s32 GetNumberOfDaysInMonth(u16 year, u16 month);
void DrawCalendarPicture(s32 column, s32 row, s32 picture, u16 dimmed);
void MarkCalendarDay(u32 column, u32 row);
void DrawCalendarToday(s32 column, s32 row);
void DrawCalendarCursor(s32 column, s32 row);
s32 CountEventsOnDay(u32 day);

/* the 5 weeks of the calendar: the numbers of the days, marks on those something happens on, and frames
   around today and the chosen day */
void DrawCalendarDays(void) {
    struct Date date = CALENDAR_SCREEN->first;
    s32 i;

    for (i = 0; i < 35; i++) {
        s32 column = i % 7;
        s32 row = i / 7;
        s32 day;
        u16 in_month;

        if (SAME_DATE(date, CALENDAR_SCREEN->month)) DrawCalendarCursor(column, row);
        day = date.day;
        in_month = 0;
        if (date.month == CALENDAR_SCREEN->month.month) in_month = 1;
        DrawCalendarPicture(column, row, day, in_month);
        if (CountEventsOnDay(CALENDAR_SCREEN->first_day + i)) MarkCalendarDay(column, row);
        if (SAME_DATE(date, CALENDAR_SCREEN->today)) DrawCalendarToday(column, row);
        if (date.day == GetNumberOfDaysInMonth(date.year, date.month)) {
            date.day = 1;
            date.month++;
            if (date.month > 12) {
                date.month = 1;
                date.year++;
            }
        } else date.day++;
    }
}
