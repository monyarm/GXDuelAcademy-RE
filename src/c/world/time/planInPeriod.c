#include "global.h"
#include "structs/SaveData.h"

u16 AddSaveDay(struct SaveDay *day);
u32 RemoveFreeTime(u8 (*list)[2], u16 index);
s32 Mod(s32, s32);
s32 Random(void);

/* picks at random one of the days of the list (each a day and a period) that are in this period, writes the
   event there and takes the day off the list; returns how many days the list has left */
u32 PlanInPeriod(u8 (*days)[2], u32 count, struct SaveDay *event, u32 period) {
    u16 found[8];
    u32 found_count, i;
    u16 *pick;

    if (count == 0) return 0;
    found_count = 0;
    for (i = 0; i < count; i++)
        if (((u16 *)days)[i] >> 8 == period) found[found_count++] = i;
    if (found_count != 0) {
        pick = &found[Mod(Random() & 0xFFFF, found_count)];
        event->day = days[*pick][0] + 64;
        event->period = period;
        if (AddSaveDay(event) == 1) goto take;
    }
    return count;
take:
    return RemoveFreeTime(days, *pick);
}
