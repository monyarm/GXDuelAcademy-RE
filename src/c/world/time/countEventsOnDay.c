#include "global.h"

u16 F_080BE89C(u32 day, u16 period, char *out);

/* in how many periods of a day, and the day as a whole, something happens */
s32 CountEventsOnDay(u32 day) {
    s32 count = 0;
    s32 period;

    for (period = 0; period < 4; period++) {
        if (F_080BE89C(day, period, NULL)) count++;
    }
    return count;
}
