#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the event of talking to Torrey, 0 for none */
u32 GetTorreyEvent(void) {
    u32 event = 0;

    if (!SaveData.characters[CHARACTER_TORREY].met) event = 317;
    if (event == 0) {
        if (SaveData.player.rank <= 2u) event = 420;
        else if (SaveData.player.rank <= 10u) event = 260;
    }
    return event;
}
