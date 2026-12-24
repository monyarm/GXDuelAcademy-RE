#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the event of talking to Beauregard, 0 for none */
u32 GetBeauregardEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.rank; /* not used */

    if (!SaveData.characters[CHARACTER_BEAUREGARD].met) event = 314;
    if (event == 0) {
        if (SaveData.rank <= 2u) event = 405;
        else if (SaveData.rank <= 10u) event = 245;
    }
    return event;
}
