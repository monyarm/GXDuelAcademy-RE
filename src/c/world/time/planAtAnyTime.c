#include "global.h"
#include "structs/SaveData.h"

u16 AddSaveDay(struct SaveDay *day);
u32 RemoveFreeTime(u16 *days, u32 index);
s32 Mod(s32, s32);
s32 Random(void);

/* writes the event into one of the free times of the list, at random; returns how many are left */
u32 PlanAtAnyTime(u16 *days, u32 count, struct SaveDay *event) {
    u32 pick, period;

    if (count == 0) return 0;
    pick = Mod(Random() & 0xFFFF, count);
    period = days[pick] >> 8;
    event->day = *(u8 *)&days[pick] + 64;
    event->period = period;
    switch (AddSaveDay(event)) {
        case 1:
            return RemoveFreeTime(days, pick);
        default:
            return count;
    }
}
