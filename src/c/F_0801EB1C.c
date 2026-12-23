#include "global.h"
#include "game/action.h"

u32 F_08009E90(void);

void F_0801EB1C(void) {
    if (!ActionQueue.current.params[0] || F_08009E90()) ActionQueue.running = 0;
}
