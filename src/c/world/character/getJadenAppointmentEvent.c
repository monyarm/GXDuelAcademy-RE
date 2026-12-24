#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Jaden */
u32 GetJadenAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 15, 21, 27);
    return event;
}
