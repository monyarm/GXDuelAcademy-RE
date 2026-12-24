#include "global.h"
#include "counters.h"
#include "game/character_event.h"
#include "rooms.h"

/* the event of talking to Banner */
u32 GetBannerEvent(u32 room) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;
    u32 dorm = SaveData.player.dorm;

    if (dorm == DORM_SLIFER && SaveData.counters[COUNTER_WINS_AGAINST_JADEN].count > 2u &&
        SaveData.counters[COUNTER_WINS_AGAINST_SYRUS].count > 2u &&
        SaveData.counters[COUNTER_WINS_AGAINST_CHUMLEY].count > 2u &&
        SaveData.counters[COUNTER_WINS_AGAINST_BANNER].count > 4u &&
        room == ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM)
        event = 610;
    if (event == 0) {
        EVENT_BY_RANK(rank, 170, 176, 182);
    }
    return event;
}
