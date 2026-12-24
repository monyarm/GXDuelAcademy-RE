#include "global.h"
#include "game/character_event.h"
#include "characters.h"

u32 GetBastionEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank; /* not used */

    if (!SaveData.characters[CHARACTER_BASTION].met) event = EVENT_MEET_BASTION;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, EVENT_BASTION_DUEL);
    }
    return event;
}
