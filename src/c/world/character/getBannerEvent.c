#include "global.h"
#include "game/character_event.h"
#include "rooms.h"

/* the event of talking to Banner */
u32 GetBannerEvent(u32 room) {
    u32 event = 0;
    u32 rank = SaveData.rank;
    u32 dorm = SaveData.dorm;

    if (dorm == DORM_SLIFER && SaveData.card_counts[9].count > 2u && SaveData.card_counts[10].count > 2u &&
        SaveData.card_counts[11].count > 2u && SaveData.card_counts[12].count > 4u &&
        room == ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM)
        event = 610;
    if (event == 0) {
        EVENT_BY_RANK(rank, 170, 176, 182);
    }
    return event;
}
