#include "global.h"
#include "game/action.h"

u32 F_08009EA0(void);

void F_0801EB48(void) {
    if (F_08009EA0()) ActionQueue.running = 0;
}
