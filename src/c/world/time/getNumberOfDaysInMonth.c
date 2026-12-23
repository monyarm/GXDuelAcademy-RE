#include "global.h"
#include "game/calendar.h"

extern const u16 calendar_month_days[];

u16 GetNumberOfDaysInMonth(u16 year, u16 month) {
    if (month == 2 && CheckLeapYear(year)) return calendar_month_days[1] + 1;
    return calendar_month_days[(month + 11) % 12];
}
