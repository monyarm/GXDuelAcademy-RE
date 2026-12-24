#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the event of talking to Damon, 0 for none */
u32 GetDamonEvent(void) {
    u32 event = 0;

    if (!SaveData.characters[CHARACTER_DAMON].met) event = 316;
    if (event == 0) {
        if (SaveData.player.rank <= 2u) event = 415;
        else if (SaveData.player.rank <= 10u) event = 255;
    }
    return event;
}
