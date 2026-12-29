#include "global.h"
#include "game/calendar.h"

s32 GetNthWeekdayOfMonth(u32 year, u32 month, u32 n, enum Weekday weekday);

/* the 4th Friday of a month; of September and January for August and December */
s32 GetFourthFriday(u32 year, u32 month) {
    if (month == 8) {
        month = 9;
    } else if (month == 12) {
        month = 1;
        year++;
    }
    GetWeekday(year, month, 1);
    DateToDays(year, month, 1);
    return GetNthWeekdayOfMonth(year, month, 4, 5);
}
