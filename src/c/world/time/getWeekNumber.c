#include "global.h"
#include "game/calendar.h"

s32 GetWeekNumber(s32 year, s32 month, s32 day) {
    return DateToDays(year, month, day) / 7 + 1;
}

s32 GetDateWeekNumber(struct Date *date) {
    return GetWeekNumber(date->year, date->month, date->day);
}
