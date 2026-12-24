#include "global.h"
#include "game/character_event.h"

u32 GetChumleyAppointmentEvent(void) {
    u32 event;

    EVENT_BY_RANK(SaveData.player.rank, 55, 61, 67);
    return event;
}
