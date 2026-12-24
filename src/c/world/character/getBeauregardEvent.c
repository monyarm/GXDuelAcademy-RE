#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "structs/SaveData.h"

u32 GetBeauregardEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank; /* not used */

    if (!SaveData.characters[CHARACTER_BEAUREGARD].met) event = EVENT_MEET_BEAUREGARD;
    if (event == 0) {
        if (SaveData.player.rank <= 2u) event = EVENT_BEAUREGARD_DUEL_TOP;
        else if (SaveData.player.rank <= 10u) event = EVENT_BEAUREGARD_DUEL_MIDDLE;
    }
    return event;
}
