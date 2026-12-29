#include "global.h"
#include "game/event.h"

/* a copy of EventGoto for event opcode 17, which no event uses */
s32 EventGoto3(const u16 *args) {
    EVENT_JUMP(args[0]);
    return 1;
}
