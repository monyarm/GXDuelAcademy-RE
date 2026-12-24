#include "global.h"
#include "game/character_event.h"
#include "structs/SaveData.h"

#define DECLARE(Name) u32 Get##Name##AppointmentEvent(void);
#define CASE(Name)                             \
    case ENUM_NAME(CHARACTER_, Name, ):        \
        event = Get##Name##AppointmentEvent(); \
        break;

EACH_CHARACTER(DECLARE)

u32 SetRoomAppointmentEvent(s32 character, s32 room) {
    u32 event = 0;

    switch (character) { EACH_CHARACTER(CASE) }
    SaveData.rooms[room].event = event;
    return event;
}
