#include "global.h"
#include "characters.h"
#include "game/character_event.h"

u32 GetChazzEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    if (!SaveData.characters[CHARACTER_CHAZZ].met) event = EVENT_MEET_CHAZZ;
    if (event == 0) {
        EVENT_BY_RANK(rank, EVENT_CHAZZ_DUEL);
    }
    return event;
}
