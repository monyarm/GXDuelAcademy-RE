#include "global.h"
#include "counters.h"
#include "game/event.h"

void TakeFromCounter(u32 counter, u32 count);
void AddToCounter(enum Counter counter, u32 count);

s32 EventAddCounter(const u16 *args) {
    u16 first = args[0];
    s32 add = COUNTER_ADDS(first);
    u16 counter = COUNTER_TO_ADD_TO(first);
    u16 count = args[1];

    if (add == 1) AddToCounter(counter, count);
    else TakeFromCounter(counter, count);
    return 1;
}
