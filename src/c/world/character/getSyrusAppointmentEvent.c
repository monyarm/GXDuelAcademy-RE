#include "global.h"
#include "game/character_event.h"

u32 GetSyrusAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_SYRUS_APPOINTMENT);
    return event;
}
