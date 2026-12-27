#include "global.h"
#include "structs/SaveData.h"

u16 FormatDayRecord(u32 day, u16 period, char *out);

/* in how many periods of a day, and the day as a whole, something happens */
s32 CountEventsOnDay(u32 day) {
    s32 count = 0;
    s32 period;

    for (period = 0; period <= PERIOD_NONE; period++) {
        if (FormatDayRecord(day, period, NULL)) count++;
    }
    return count;
}
