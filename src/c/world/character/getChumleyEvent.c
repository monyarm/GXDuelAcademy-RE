#include "global.h"
#include "game/character_event.h"

u32 GetChumleyEvent(void) {
    u32 event = 0;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_CHUMLEY_DUEL);
    return event;
}
