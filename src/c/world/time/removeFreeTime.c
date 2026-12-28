#include "global.h"
#include "game/plan.h"

/* takes entry `index` off the list of free times; returns how many it has left */
u32 RemoveFreeTime(u16 *times, u32 index) {
    u16 *time = &times[index];
    u32 left = index;
    u32 i;

    for (i = left; i < FREE_TIME_COUNT; i++) {
        time[0] = time[1];
        if (time[0] == FREE_TIME_NONE) break;
        time++;
        left++;
    }
    return left;
}
