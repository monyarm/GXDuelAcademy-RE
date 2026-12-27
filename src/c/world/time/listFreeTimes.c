#include "global.h"
#include "game/plan.h"
#include "rooms.h"

/* in the next five days: day | period << 8; returns how many */
u32 ListFreeTimes(u16 *days) {
    u32 count = 0;
    u32 day, period;

    for (day = 0; day < 5; day++) {
        for (period = 0; period < PERIOD_COUNT; period++) {
            if (!FindSaveDay(SaveData.today + day, period)) {
                *days++ = (u8)day | (u8)period << 8;
                count++;
            }
        }
    }
    return count;
}
