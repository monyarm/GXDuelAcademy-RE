#include "global.h"
#include "structs/SaveData.h"
#include "game/plan.h"
#include "game/random.h"

/* writes the event into one period of a day that is free from morning to evening; where there is none, into any free time */
u32 PlanOnFreeDay(u16 *times, u32 count, struct SaveDay *event) {
    u16 whole_days[FREE_TIME_COUNT];
    u32 found, pick, period, i, day, next_day;

    if (count == 0) return 0;

    found = 0;
    for (i = 0; i < count;) {
        u32 first, second, third;

        first = times[i];
        day = FREE_DAY(times[i]);
        period = FREE_PERIOD(first);
        if (period != PERIOD_MORNING) {
            i++;
            continue;
        }
        next_day = FREE_DAY(times[i + 1]);
        second = times[i + 1];
        if (day != next_day) {
            i++;
            continue;
        }
        third = times[i + 2];
        if (day == FREE_DAY(times[i + 2])) {
            whole_days[found] = first;
            whole_days[found + 1] = second;
            whole_days[found + 2] = third;
            found += 3;
            i += 3;
        } else {
            i++;
        }
    }
    if (found == 0) {
        for (i = 0; i < count; i++) whole_days[i] = times[i];
        found = count;
    }

    pick = RANDOM(found);
    day = FREE_DAY(whole_days[pick]);
    period = FREE_PERIOD(whole_days[pick]);
    event->day = day + TODAY;
    event->period = period;
    if (AddSaveDay(event) == 1) return RemoveFreeTime(times, pick);
    return count;
}
