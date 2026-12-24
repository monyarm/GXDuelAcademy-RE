#include "global.h"
#include "characters.h"
#include "game/character_event.h"

/* the event of talking to Chazz */
u32 GetChazzEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    if (!SaveData.characters[CHARACTER_CHAZZ].met) event = 305;
    if (event == 0) {
        EVENT_BY_RANK(rank, 110, 116, 122);
    }
    return event;
}
