#include "global.h"
#include "game/calendar.h"

void DaysToDate(u32 days, struct Date *date) {
    s32 year, month, day;

    DaysToYearMonthDay(days, &year, &month, &day);
    date->year = year;
    date->month = month;
    date->day = day;
}
