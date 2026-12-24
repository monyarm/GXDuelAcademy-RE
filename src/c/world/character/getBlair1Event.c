#include "global.h"
#include "game/character_event.h"
#include "characters.h"

u32 GetBlair1Event(void) {
    s32 event = 0;
    u32 rank = SaveData.player.rank; /* not used, but needed to match */

    if (!SaveData.characters[CHARACTER_BLAIR_1].met) event = EVENT_MEET_BLAIR_1;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, EVENT_BLAIR_1_DUEL);
    }
    return event;
}
