#include "global.h"
#include "game/plan.h"

s32 Mod(s32, s32);
s32 Random(void);

/* writes the event into one of the free times of the list, at random; returns how many are left */
u32 PlanAtAnyTime(u16 *days, u32 count, struct SaveDay *event) {
    u32 pick, period;

    if (count == 0) return 0;
    pick = Mod(Random() & 0xFFFF, count);
    period = FREE_PERIOD(days[pick]);
    event->day = FREE_DAY(days[pick]) + TODAY;
    event->period = period;
    switch (AddSaveDay(event)) {
        case 1:
            return RemoveFreeTime(days, pick);
        default:
            return count;
    }
}
