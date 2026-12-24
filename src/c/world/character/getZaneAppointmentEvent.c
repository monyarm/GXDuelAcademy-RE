#include "global.h"
#include "game/character_event.h"

u32 GetZaneAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_ZANE_APPOINTMENT);
    return event;
}
