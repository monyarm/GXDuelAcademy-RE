#include "global.h"
#include "structs/ScreenWork.h"
void DaysToYearMonthDay(u32 days, u32 *year, u32 *month, u32 *day);
u32 GetNumberOfDaysInMonth(u32 year, u32 month);

static inline u32 FirstDayOfMonth(u32 next_day, u32 day_of_month) {
    return next_day - day_of_month;
}

/* 1 if the calendar can move from a day: a week or a day back or on, a month on or back */
s32 CanMoveInCalendar(u32 day, CalendarMove32 move) {
    switch (move) {
        case MOVE_WEEK_BACK:
            if (day > CALENDAR_SCREEN->first_shown + 6) return 1;
            break;
        case MOVE_WEEK_ON:
            if (day + 7 < CALENDAR_SCREEN->last_shown) return 1;
            break;
        case MOVE_DAY_ON:
            if (day + 1 < CALENDAR_SCREEN->last_shown) return 1;
            break;
        case MOVE_MONTH_BACK: {
            u32 year, month, day_of_month;

            DaysToYearMonthDay(day, &year, &month, &day_of_month);
            day = FirstDayOfMonth(day + 1, day_of_month);
        }
        case MOVE_DAY_BACK:
            if (day > CALENDAR_SCREEN->first_shown) return 1;
            break;
        case MOVE_MONTH_ON: {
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
