#include "global.h"
#include "game/character_event.h"

u32 GetAlexisAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_ALEXIS_APPOINTMENT);
    return event;
}
