#include "global.h"
#include "game/plan.h"
#include "schedule.h"

/* writes a duel with a character on a day into the calendar */
u16 PlanAppointment(u32 day, u32 period, u32 character, u32 room) {
    struct SaveDay new_day;

    new_day.day = day + TODAY;
    new_day.period = period;
    new_day.character = (u16)character;
    new_day.room = (u16)room;
    new_day.unk_3_4 = 1;
    new_day.kind = SCHEDULE_DATE;
    new_day.script = 497;
    new_day.unk_4_4 = 0;
    return AddSaveDay(&new_day);
}
