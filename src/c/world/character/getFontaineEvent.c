#include "global.h"
#include "characters.h"
#include "game/character_event.h"

u32 GetFontaineEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;
    u32 dorm = SaveData.player.dorm;

    if (!SaveData.characters[CHARACTER_FONTAINE].met) event = EVENT_MEET_FONTAINE;
    if (event == 0) {
        if (dorm <= DORM_RA && rank == 13) event = EVENT_FONTAINE_IS_KIND;
        if (event == 0) {
            EVENT_BY_RANK(rank, EVENT_FONTAINE_DUEL);
        }
    }
    return event;
}
