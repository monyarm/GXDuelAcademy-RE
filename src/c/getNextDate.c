#include "global.h"
#include "game/calendar.h"
#include "structs/SaveData.h"

/* the number of the next day with this date */
u32 GetNextDate(u32 month, u32 day) {
    u32 year, this_month, today;

    DaysToYearMonthDay(SaveData.week_day, &year, &this_month, &today);
    if (this_month > month || (this_month == month && today >= day)) year++;
    return DateToDays(year, month, day);
}
