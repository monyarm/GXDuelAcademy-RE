#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "structs/SaveData.h"

s32 EventIfNotMet(const u16 *args) {
    u16 script = args[1];

    if (!SaveData.characters[args[0]].met) {
        EVENT_JUMP(script);
    }
    return 1;
}
