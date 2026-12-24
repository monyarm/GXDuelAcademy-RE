#include "global.h"
#include "game/character_event.h"

/* the event of a duel appointment with Alexis */
u32 GetAlexisAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 95, 101, 107);
    return event;
}
