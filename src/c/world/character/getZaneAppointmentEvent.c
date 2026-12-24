#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Zane */
u32 GetZaneAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 135, 141, 147);
    return event;
}
