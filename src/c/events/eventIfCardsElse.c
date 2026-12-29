#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "game/trunk_filter.h"

s32 EventIfCardsElse(const u16 *args) {
    u16 script = args[0], otherwise = args[1];

    if (CountUnusedCards(NULL, FILTER_ALL_CARDS, CARD_STAT_NONE, COMPARE_NONE, 0)) {
        if (script) {
            EVENT_JUMP(script);
        }
    } else if (otherwise) {
        EVENT_JUMP(otherwise);
    }
    return 1;
}
