#include "global.h"
#include "game/calendar.h"

/* Zeller's congruence: January and February count as months 13 and 14 of the year before */
s32 DateToDays(s32 year, s32 month, s32 day) {
    s32 leap_days = year / 4 - year / 100 + year / 400;

    if (month < 3) {
        month += 12;
        if (CheckLeapYear(year)) leap_days--;
        year--;
    }
    return year * 365 + leap_days + month * 28 + (month * 13 + 8) / 5 + day - 308;
}
