#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the event of talking to Dimitri, 0 for none */
u32 GetDimitriEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank; /* not used */

    if (!SaveData.characters[CHARACTER_DIMITRI].met) event = 315;
    if (event == 0) {
        if (SaveData.player.rank <= 2u) event = 410;
        else if (SaveData.player.rank <= 10u) event = 250;
    }
    return event;
}
