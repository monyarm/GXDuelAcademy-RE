#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "structs/SaveData.h"

s32 EventIfRankAbove(const u16 *args) {
    u16 script = args[1];

    if (SaveData.player.rank > args[0]) {
        EVENT_JUMP(script);
    }
    return 1;
}
