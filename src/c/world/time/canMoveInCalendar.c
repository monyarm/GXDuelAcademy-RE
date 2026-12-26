#include "global.h"
#include "structs/ScreenWork.h"
void DaysToYearMonthDay(u32 days, u32 *year, u32 *month, u32 *day);
u32 GetNumberOfDaysInMonth(u32 year, u32 month);

static inline u32 FirstDayOfMonth(u32 next_day, u32 day_of_month) {
    return next_day - day_of_month;
}

/* 1 if the calendar can move from a day: a week or a day back or on, a month on or back */
s32 CanMoveInCalendar(u32 day, u32 direction) {
    switch (direction) {
        case 0:
            if (day > CALENDAR_SCREEN->first_shown + 6) return 1;
            break;
        case 1:
            if (day + 7 < CALENDAR_SCREEN->last_shown) return 1;
            break;
        case 3:
            if (day + 1 < CALENDAR_SCREEN->last_shown) return 1;
            break;
        case 5: {
            u32 year, month, day_of_month;

            DaysToYearMonthDay(day, &year, &month, &day_of_month);
            day = FirstDayOfMonth(day + 1, day_of_month);
        }
        case 2:
            if (day > CALENDAR_SCREEN->first_shown) return 1;
            break;
        case 4: {
            u32 year, month, day_of_month;

            DaysToYearMonthDay(day, &year, &month, &day_of_month);
            day = FirstDayOfMonth(day + 1, day_of_month);
            day += GetNumberOfDaysInMonth(year, month);
            if (day < CALENDAR_SCREEN->last_shown) return 1;
            break;
        }
    }
    return 0;
}
