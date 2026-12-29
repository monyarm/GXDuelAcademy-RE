#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "game/trunk_filter.h"

s32 EventIfCards(const u16 *args) {
    u16 script = args[0];

    if (CountUnusedCards(NULL, GIFT_CARD_FILTER) && script) {
        EVENT_JUMP(script);
    }
    return 1;
}
