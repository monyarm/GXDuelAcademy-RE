#include "global.h"
#include "characters.h"
#include "game/character_event.h"

u32 GetZaneEvent(void) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    if (!SaveData.characters[CHARACTER_ZANE].met) event = 1;
    if (event == 0) {
        EVENT_BY_RANK(rank, EVENT_ZANE_DUEL);
    }
    return event;
}
