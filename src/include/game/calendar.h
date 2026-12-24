#ifndef GAME_CALENDAR_H
#define GAME_CALENDAR_H

#include "structs/Date.h"

enum Weekday
{
    SUNDAY,
    MONDAY,
    TUESDAY,
    WEDNESDAY,
    THURSDAY,
    FRIDAY,
    SATURDAY,
};

#define WEEKDAY(day) ((day) % 7) /* of the number of a day */

u16 CheckLeapYear(u16 year);
u16 GetNumberOfDaysInMonth(u16 year, u16 month);
s32 DateToDays(s32 year, s32 month, s32 day);
s32 StructDateToDays(struct Date *date);
s32 GetWeekday(s32 year, s32 month, s32 day);
s32 GetStructDateWeekday(struct Date *date);
s32 GetWeekNumber(s32 year, s32 month, s32 day); /* from 1 */
void DaysToYearMonthDay(u32 days, s32 *year, s32 *month, s32 *day);
void DaysToDate(u32 days, struct Date *date);

#endif
