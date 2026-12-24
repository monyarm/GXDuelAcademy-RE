#include "global.h"

void TakeFromCounter(u32 counter, u32 count);
void AddToCounter(u32 counter, u32 count);

/* adds to a counter (bit 15 set) or takes from it */
s32 EventAddCounter(const u16 *args) {
    u16 first = args[0];
    s32 add = first >> 15;
    u16 counter = first & 0x7FFF;
    u16 count = args[1];

    if (add == 1) AddToCounter(counter, count);
    else TakeFromCounter(counter, count);
    return 1;
}
