#include "global.h"
#include "game/character_event.h"

u32 GetBastionAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_BASTION_APPOINTMENT);
    return event;
}
