#include "global.h"
#include "game/character_event.h"

u32 GetJadenAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_JADEN_APPOINTMENT);
    return event;
}
