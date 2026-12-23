#ifndef GAME_CALENDAR_H
#define GAME_CALENDAR_H

#include "structs/Date.h"

u16 CheckLeapYear(u16 year);
u16 GetNumberOfDaysInMonth(u16 year, u16 month);
/* the number of a day; % 7 is its weekday */
s32 DateToDays(s32 year, s32 month, s32 day);
s32 StructDateToDays(struct Date *date);
s32 GetWeekday(s32 year, s32 month, s32 day); /* the weekday */
s32 GetStructDateWeekday(struct Date *date);
s32 GetWeekNumber(s32 year, s32 month, s32 day); /* the week, from 1 */
void DaysToYearMonthDay(u32 days, s32 *year, s32 *month, s32 *day);
void DaysToDate(u32 days, struct Date *date);

#endif
