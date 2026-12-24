#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Bastion */
u32 GetBastionAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 75, 81, 87);
    return event;
}
