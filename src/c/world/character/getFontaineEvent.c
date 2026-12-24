#include "global.h"
#include "characters.h"
#include "game/character_event.h"

/* the event of talking to Fontaine */
u32 GetFontaineEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;
    u32 dorm = SaveData.player.dorm;

    if (!SaveData.characters[CHARACTER_FONTAINE].met) event = 309;
    if (event == 0) {
        if (dorm <= DORM_RA && rank == 13) event = 557;
        if (event == 0) {
            EVENT_BY_RANK(rank, 190, 196, 202);
        }
    }
    return event;
}
