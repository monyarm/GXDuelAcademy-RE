#include "global.h"
#include "counters.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the event of talking to Sartyr, 0 for none */
u32 GetSartyrEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank; /* not used */

    if (!SaveData.characters[CHARACTER_SARTYR].met) event = 310;
    if (event == 0) {
        if (SaveData.counters[COUNTER_SARTYR_MISSED].running == 1 &&
            SaveData.counters[COUNTER_SARTYR_MISSED].count == 0)
            event = 584;
        if (event == 0) {
            if (SaveData.player.rank <= 2u) event = 210;
            else if (SaveData.player.rank <= 10u) event = 216;
        }
    }
    return event;
}
