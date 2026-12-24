#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Chazz */
u32 GetChazzAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 115, 121, 127);
    return event;
}
