#include "global.h"
#include "game/character_event.h"

/* the event of talking to Chumley */
u32 GetChumleyEvent(void) {
    u32 event = 0;

    EVENT_BY_RANK(SaveData.player.rank, 50, 56, 62);
    return event;
}
