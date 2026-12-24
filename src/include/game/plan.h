#ifndef GAME_PLAN_H
#define GAME_PLAN_H

#include "structs/SaveData.h"

/* Planning events in the calendar (SaveData.days). A day there counts from today. */
#define TODAY 64

/* A free time of the next days (ListFreeTimes): day | period << 8. */
#define FREE_DAY(time)    (*(u8 *)&(time))
#define FREE_PERIOD(time) ((time) >> 8)

/* an event script with a character in a room, but for its time */
#define SET_EVENT(event, character_, room_, script_) \
    event.character = character_;                    \
    event.room = room_;                              \
    event.unk_3_4 = 7;                               \
    event.kind = SCHEDULE_EVENT;                     \
    event.unk_6_0 = 1;                               \
    event.script = script_

s32 FindSaveDay(u32 day, u32 period);
u16 AddSaveDay(struct SaveDay *day);
u32 FindLastAppointment(u32 from, u32 to, u32 character);
u32 GetEventDay(u32 year, u32 month, u32 day);

void ClearFreeTimes(u16 *times);
u32 ListFreeTimes(u16 *times); /* how many */

/* these return how many free times are left */
u32 RemoveFreeTime(u16 *times, u32 index);
u32 PlanAtAnyTime(u16 *times, u32 count, struct SaveDay *event);
u32 PlanInPeriod(u16 *times, u32 count, struct SaveDay *event, u32 period);
u32 PlanAfter(u16 *times, u32 count, u32 day, u32 period, struct SaveDay *event);
u32 PlanOnFreeDay(u16 *times, u32 count, struct SaveDay *event);

#endif
