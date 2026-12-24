#include "global.h"
#include "structs/SaveData.h"

u16 AddSaveDay(struct SaveDay *day);

/* writes a duel with a character on a day into the calendar */
u16 PlanAppointment(u32 day, u32 period, u32 character, u32 room) {
    struct SaveDay new_day;

    new_day.day = day + 64;
    new_day.period = period;
    new_day.character = (u16)character;
    new_day.room = (u16)room;
    new_day.unk_3_4 = 1;
    new_day.kind = 3;
    new_day.script = 0x1F1;
    new_day.unk_4_4 = 0;
    return AddSaveDay(&new_day);
}
