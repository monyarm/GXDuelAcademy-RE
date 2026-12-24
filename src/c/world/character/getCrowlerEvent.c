#include "global.h"
#include "game/character_event.h"

/* the event of talking to Crowler */
u32 GetCrowlerEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    EVENT_BY_RANK(rank, 150, 156, 162);
    return event;
}
