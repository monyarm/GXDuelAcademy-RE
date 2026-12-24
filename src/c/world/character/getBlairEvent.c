#include "global.h"
#include "game/character_event.h"

/* the event of talking to Blair */
u32 GetBlairEvent(void) {
    u32 event = 0;

    EVENT_BY_RANK(SaveData.player.rank, 265, 270, 275);
    return event;
}
