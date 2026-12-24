#include "global.h"
#include "counters.h"
#include "characters.h"
#include "rooms.h"
#include "game/character_event.h"
#include "flags.h"
#include "game/event.h"

u32 GetDuelStatByType(u32 character, u32 stat);

u32 GetJadenEvent(u32 room) {
    u32 event = 0;

    if (SaveData.counters[COUNTER_BLAIR_1_ARRIVED].running &&
        SaveData.counters[COUNTER_BLAIR_1_ARRIVED].count == 0 && room == ROOM_HARBOR_HARBOR &&
        !GetFlag(FLAG_SAW_HEROES_SCOLDED)) {
        u32 duels = GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_WINS);

        if (duels > GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_DUELS) >> 1) event = EVENT_HEROES_SCOLDED;
    }
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, EVENT_JADEN_DUEL);
    }
    return event;
}
