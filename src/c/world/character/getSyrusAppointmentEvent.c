#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Syrus */
u32 GetSyrusAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 35, 41, 47);
    return event;
}
