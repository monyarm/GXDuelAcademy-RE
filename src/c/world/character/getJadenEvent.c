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

    if (SaveData.card_counts[8].unk_0_0 && SaveData.card_counts[8].count == 0 && room == ROOM_HARBOR_HARBOR &&
        !GetFlag(FLAG_SAW_HEROES_SCOLDED)) {
        u32 duels = GetDuelStatByType(CHARACTER_JADEN, 1);

        if (duels > GetDuelStatByType(CHARACTER_JADEN, 6) >> 1) event = 597;
    }
    if (event == 0) {
        EVENT_BY_RANK(SaveData.rank, 10, 16, 22);
    }
    return event;
}
