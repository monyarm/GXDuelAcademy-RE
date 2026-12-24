#include "global.h"
#include "characters.h"
#include "rooms.h"
#include "game/character_event.h"
#include "flags.h"
#include "game/event.h"

u32 GetDuelStatByType(u32 character, u32 stat);

/* the event of talking to Jaden */
u32 GetJadenEvent(u32 room) {
    u32 event = 0;

    if (SaveData.counters[8].running && SaveData.counters[8].count == 0 && room == ROOM_HARBOR_HARBOR &&
        !GetFlag(FLAG_SAW_HEROES_SCOLDED)) {
        u32 duels = GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_WINS);

        if (duels > GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_DUELS) >> 1) event = 597;
    }
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, 10, 16, 22);
    }
    return event;
}
