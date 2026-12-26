#include "global.h"

void SetCounter(u32 counter, u32 count, u32 daily, u32 keep);

/* sets a counter; bit 15: it counts down by the day, bit 14: it goes on at 0 */
s32 EventSetCounter(const u16 *args) {
    u32 daily, keep;

    daily = args[0] >> 15;
    keep = HAS_BIT(args[0], 14);
    SetCounter(args[0] & 0x3FFF, args[1], daily, keep);
    return 1;
}
