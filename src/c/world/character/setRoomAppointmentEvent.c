#include "global.h"
#include "game/character_event.h"
#include "structs/SaveData.h"

#define DECLARE(character, name) u32 Get##name##AppointmentEvent(void);
#define CASE(character, name)                  \
    case character:                            \
        event = Get##name##AppointmentEvent(); \
        break;

EACH_CHARACTER(DECLARE)

u32 SetRoomAppointmentEvent(s32 character, s32 room) {
    u32 event = 0;

    switch (character) { EACH_CHARACTER(CASE) }
    SaveData.rooms[room].event = event;
    return event;
}
