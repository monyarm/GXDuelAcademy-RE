#include "global.h"
#include "game/event.h"

/* a copy of EventGoto for event opcode 15, which no event uses */
s32 EventGoto2(const u16 *args) {
    EVENT_JUMP(args[0]);
    return 1;
}
