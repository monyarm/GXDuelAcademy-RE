#include "global.h"
#include "game/character_event.h"

u32 GetBlairEvent(void) {
    u32 event = 0;

    EVENT_BY_RANK(SaveData.player.rank, EVENT_BLAIR_DUEL);
    return event;
}
