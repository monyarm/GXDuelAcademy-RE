#include "global.h"
#include "game/calendar.h"

/* the date of a day's number */
void DaysToYearMonthDay(u32 days, s32 *year, s32 *month, s32 *day) {
    s32 y, m, d;
    u32 left = days + 274;
    u32 length, month_length;

    y = 0;
    m = 1;
    d = 1;
    while (length = CheckLeapYear(y) ? 366 : 365, left >= length) {
        left -= length;
        y++;
    }
    while (month_length = GetNumberOfDaysInMonth(y, m), left >= month_length) {
        left -= month_length;
        if (++m > 12) m = 1;
    }
    d += left;
    if (year) *year = y;
    if (month) *month = m;
    if (day) *day = d;
}
