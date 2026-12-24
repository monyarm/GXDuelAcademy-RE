#include "global.h"
#include "game/character_event.h"

u32 GetCrowlerEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    EVENT_BY_RANK(rank, EVENT_CROWLER_DUEL);
    return event;
}
