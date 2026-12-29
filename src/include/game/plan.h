#ifndef GAME_PLAN_H
#define GAME_PLAN_H

#include "rooms.h"
#include "characters.h"
#include "structs/SaveData.h"

/* Planning events in the calendar (SaveData.days). A day there counts from today. */
#define TODAY 64

/* SaveDay.busy; all that is read of it is whether it is 0 */
#define BUSY_APPOINTMENT 1
#define BUSY_EVENT       7

/* an event the calendar does not show, but for its time, character and script */
#define SET_HIDDEN_PLAN(plan, kind_, room_) \
    plan.room = room_;                      \
    plan.busy = BUSY_EVENT;                 \
    plan.kind = kind_;                      \
    plan.unused_4_4 = 0;                    \
    plan.hidden = 1

#define FREE_TIME_COUNT      16     /* slots in the free-time list of the next days */
#define FREE_TIME_NONE       0xFFF  /* a slot with no free time */
#define FREE_TIME_INDEX_NONE 0xFFFF /* no slot of the list */

/* A free time of the next days (ListFreeTimes): day | period << 8. */
#define FREE_DAY(time)    (*(u8 *)&(time))
#define FREE_PERIOD(time) ((time) >> 8)

/* an event script with a character in a room, but for its time */
#define SET_EVENT(day_, character_, room_, script_) \
    day_.character = character_;                    \
    day_.room = room_;                              \
    day_.busy = BUSY_EVENT;                         \
    day_.kind = SCHEDULE_EVENT;                     \
    day_.hidden = 1;                                \
    day_.event = script_

s32 FindSaveDay(u32 day, Period32 period);
u16 AddSaveDay(struct SaveDay *day);
u32 FindLastAppointment(u32 from, u32 to, enum Character character);
u32 GetEventDay(u32 year, u32 month, u32 day);

void ClearFreeTimes(u16 *times);
u32 ListFreeTimes(u16 *times); /* how many */

/* these return how many free times are left */
u32 RemoveFreeTime(u16 *times, u32 index);
u32 PlanAtAnyTime(u16 *times, u32 count, struct SaveDay *event);
u32 PlanInPeriod(u16 *times, u32 count, struct SaveDay *event, enum Period period);
u32 PlanAfter(u16 *times, u32 count, u32 day, Period32 period, struct SaveDay *event);
u32 PlanOnFreeDay(u16 *times, u32 count, struct SaveDay *event);

#endif
