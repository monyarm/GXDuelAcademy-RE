#include "global.h"
#include "game/character_event.h"
#include "characters.h"

/* the event of talking to Blair (character 20) */
u32 GetBlair1Event(void) {
    s32 event = 0;
    u32 rank = SaveData.player.rank; /* not used, but needed to match */

    if (!SaveData.characters[CHARACTER_BLAIR_1].met) event = 319;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, 425, 283, 435);
    }
    return event;
}
