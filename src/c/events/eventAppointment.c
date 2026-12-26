#include "global.h"
#include "game/event.h"
#include "structs/SaveData.h"

s32 AddSaveDay(struct SaveDay *day);

/* writes an appointment into the calendar */
s32 EventAppointment(const u16 *args) {
    struct SaveDay day;
    u16 event = args[0];
    u16 kind = APPOINTMENT_KIND(args[2]);
    u8 character = APPOINTMENT_CHARACTER(args[3]);
    u16 room = APPOINTMENT_ROOM(args[3]);
    u16 busy = APPOINTMENT_BUSY(args[3]);

    day.day = args[1] + 64;
    day.period = APPOINTMENT_PERIOD(args[3]);
    day.character = character;
    day.room = room;
    day.busy = busy;
    day.kind = kind;
    day.unused_4_4 = busy;
    day.hidden = 0;
    day.event = event;
    AddSaveDay(&day);
    return 1;
}
