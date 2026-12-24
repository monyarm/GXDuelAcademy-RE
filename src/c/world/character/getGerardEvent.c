#include "global.h"
#include "game/character_event.h"
#include "characters.h"

/* the event of talking to Gerard */
u32 GetGerardEvent(void) {
    s32 event = 0;
    u32 rank = SaveData.player.rank; /* not used, but needed to match */

    if (!SaveData.characters[CHARACTER_GERARD].met) event = 320;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, 430, 288, 440);
    }
    return event;
}
