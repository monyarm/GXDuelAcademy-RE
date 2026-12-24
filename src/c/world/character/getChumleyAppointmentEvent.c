#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Chumley */
u32 GetChumleyAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 55, 61, 67);
    return event;
}
