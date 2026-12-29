#include "global.h"
#include "game/plan.h"

/* writes the event into the first free time of the list from a day and period on; returns how many are left */
u32 PlanAfter(u16 *days, u32 count, u32 day, Period32 period, struct SaveDay *event) {
    u32 i, free_day, free_period;

    if (count == 0) return 0;
    i = 0;
    do {
        free_day = FREE_DAY(days[i]);
        free_period = FREE_PERIOD(days[i]);
        if (free_day > day || (free_day == day && free_period > period)) break;
    } while (++i < count);
    if (i == count) return i;
    event->day = free_day + TODAY;
    event->period = free_period;
    switch (AddSaveDay(event)) {
        case 1:
            return RemoveFreeTime(days, i);
        default:
            return count;
    }
}
