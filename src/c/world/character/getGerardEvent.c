#include "global.h"
#include "game/character_event.h"
#include "characters.h"

u32 GetGerardEvent(void) {
    s32 event = 0;
    u32 rank = SaveData.player.rank; /* not used, but needed to match */

    if (!SaveData.characters[CHARACTER_GERARD].met) event = EVENT_MEET_GERARD;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, EVENT_GERARD_DUEL);
    }
    return event;
}
