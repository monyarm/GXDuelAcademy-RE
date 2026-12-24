#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "structs/SaveData.h"

u32 GetTorreyEvent(void) {
    u32 event = 0;

    if (!SaveData.characters[CHARACTER_TORREY].met) event = EVENT_MEET_TORREY;
    if (event == 0) {
        if (SaveData.player.rank <= 2u) event = EVENT_TORREY_DUEL_TOP;
        else if (SaveData.player.rank <= 10u) event = EVENT_TORREY_DUEL_MIDDLE;
    }
    return event;
}
