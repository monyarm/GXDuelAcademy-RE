#include "global.h"
#include "event_ids.h"
#include "counters.h"
#include "characters.h"
#include "structs/SaveData.h"

u32 GetSartyrEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank; /* not used */

    if (!SaveData.characters[CHARACTER_SARTYR].met) event = EVENT_MEET_SARTYR;
    if (event == 0) {
        if (SaveData.counters[COUNTER_SARTYR_MISSED].running == 1 &&
            SaveData.counters[COUNTER_SARTYR_MISSED].count == 0)
            event = EVENT_LONELY_SARTYR;
        if (event == 0) {
            if (SaveData.player.rank <= 2u) event = EVENT_SARTYR_DUEL_TOP;
            else if (SaveData.player.rank <= 10u) event = EVENT_SARTYR_DUEL_MIDDLE;
        }
    }
    return event;
}
