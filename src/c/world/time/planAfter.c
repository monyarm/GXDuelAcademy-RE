#include "global.h"
#include "structs/SaveData.h"

u16 AddSaveDay(struct SaveDay *day);
u32 RemoveFreeTime(u16 *days, u32 index);

/* writes the event into the first free time of the list from a day and period on; returns how many are left */
u32 PlanAfter(u16 *days, u32 count, u32 day, u32 period, struct SaveDay *event) {
    u32 i, free_day, free_period;

    if (count == 0) return 0;
    i = 0;
    do {
        free_day = *(u8 *)&days[i];
        free_period = days[i] >> 8;
        if (free_day > day || (free_day == day && free_period > period)) break;
    } while (++i < count);
    if (i == count) return i;
    event->day = free_day + 64;
    event->period = free_period;
    switch (AddSaveDay(event)) {
        case 1:
            return RemoveFreeTime(days, i);
        default:
            return count;
    }
}
