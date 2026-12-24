#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"

s32 EventIfCards(const u16 *args) {
    u16 script = args[0];

    if (CountUnusedCards(0, 15, 4, 5, 4) && script) {
        EVENT_JUMP(script);
    }
    return 1;
}
