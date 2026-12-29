#include "global.h"
#include "counters.h"
#include "game/event.h"

void SetCounter(enum Counter counter, u32 count, u32 daily, u32 keep);

s32 EventSetCounter(const u16 *args) {
    u32 daily, keep;

    daily = COUNTER_DAILY(args[0]);
    keep = COUNTER_KEEP(args[0]);
    SetCounter(COUNTER_TO_SET(args[0]), args[1], daily, keep);
    return 1;
}
