#include "global.h"
#include "game/calendar.h"

/* the N-th WEEKDAY of a month as a number of days */
s32 GetNthWeekdayOfMonth(u32 year, u32 month, u32 n, u32 weekday) {
    u32 first_weekday = GetWeekday(year, month, 1);
    s32 first = DateToDays(year, month, 1);
    s32 days;

    if (first_weekday <= weekday) {
        days = first + (weekday - first_weekday) + (n - 1) * 7;
    } else {
        days = first + (weekday - first_weekday) + n * 7;
    }
    return days;
}
