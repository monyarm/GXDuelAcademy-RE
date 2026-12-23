#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"

s32 EventIfFlag(const u16 *args) {
    u16 flag = args[0], script = args[1];

    if (GetFlag(flag) == 1) {
        EVENT_JUMP(script);
    }
    return 1;
}
