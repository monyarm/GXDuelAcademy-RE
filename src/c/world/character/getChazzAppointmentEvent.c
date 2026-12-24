#include "global.h"
#include "game/character_event.h"

u32 GetChazzAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_CHAZZ_APPOINTMENT);
    return event;
}
