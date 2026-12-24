#include "global.h"
#include "game/character_event.h"
#include "characters.h"

/* the event of talking to Bastion */
u32 GetBastionEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank; /* not used */

    if (!SaveData.characters[CHARACTER_BASTION].met) event = 303;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, 70, 76, 82);
    }
    return event;
}
