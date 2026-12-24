#include "global.h"
#include "structs/SaveData.h"

s32 FindSaveDay(u32 day, u32 period);

/* lists the times without an event in the next five days: day | period << 8; returns how many */
u32 ListFreeTimes(u16 *days) {
    u32 count = 0;
    u32 day, period;

    for (day = 0; day < 5; day++) {
        for (period = 0; period < 3; period++) {
            if (!FindSaveDay(SaveData.week_day + day, period)) {
                *days++ = (u8)day | (u8)period << 8;
                count++;
            }
        }
    }
    return count;
}
