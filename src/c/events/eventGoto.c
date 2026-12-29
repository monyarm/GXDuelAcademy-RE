#include "global.h"
#include "game/event.h"

s32 EventGoto(const u16 *args) {
    EVENT_JUMP(args[0]);
    return 1;
}
