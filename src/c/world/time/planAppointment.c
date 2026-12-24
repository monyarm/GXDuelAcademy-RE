#include "global.h"
#include "event_ids.h"
#include "game/plan.h"
#include "schedule.h"

u16 PlanAppointment(u32 day, u32 period, u32 character, u32 room) {
    struct SaveDay new_day;

    new_day.day = day + TODAY;
    new_day.period = period;
    new_day.character = (u16)character;
    new_day.room = (u16)room;
    new_day.busy = BUSY_APPOINTMENT;
    new_day.kind = SCHEDULE_DUEL;
    new_day.event = EVENT_APPOINTMENT;
    new_day.unused_4_4 = 0;
    return AddSaveDay(&new_day);
}
