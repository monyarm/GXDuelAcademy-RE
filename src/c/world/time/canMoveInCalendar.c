#include "global.h"
#include "structs/ScreenWork.h"
void DaysToYearMonthDay(u32 days, u32 *year, u32 *month, u32 *day);
u32 GetNumberOfDaysInMonth(u32 year, u32 month);

/* the calendar screen's first and last day */
extern struct
{
    u8 unk_0[8];
    u32 first;
    u32 unk_C;
    u32 last;
} ScreenWork_calendar asm("ScreenWork");
static inline u32 FirstDayOfMonth(u32 next_day, u32 day_of_month) {
    return next_day - day_of_month;
}

/* 1 if the calendar can move from a day: a week or a day back or on, a month on or back */
s32 CanMoveInCalendar(u32 day, u32 direction) {
    switch (direction) {
        case 0:
            if (day > ScreenWork_calendar.first + 6) return 1;
            break;
        case 1:
            if (day + 7 < ScreenWork_calendar.last) return 1;
            break;
        case 3:
            if (day + 1 < ScreenWork_calendar.last) return 1;
            break;
        case 5: {
            u32 year, month, day_of_month;

            DaysToYearMonthDay(day, &year, &month, &day_of_month);
            day = FirstDayOfMonth(day + 1, day_of_month);
        }
        case 2:
            if (day > ScreenWork_calendar.first) return 1;
            break;
        case 4: {
            u32 year, month, day_of_month;

            DaysToYearMonthDay(day, &year, &month, &day_of_month);
            day = FirstDayOfMonth(day + 1, day_of_month);
            day += GetNumberOfDaysInMonth(year, month);
            if (day < ScreenWork_calendar.last) return 1;
            break;
        }
    }
    return 0;
}
