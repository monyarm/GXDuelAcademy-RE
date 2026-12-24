#include "global.h"

/* takes entry `index` off the list of free times; returns how many it has left */
u32 RemoveFreeTime(u16 *times, u32 index) {
    u16 *time = &times[index];
    u32 left = index;
    u32 i;

    for (i = left; i < 16; i++) {
        time[0] = time[1];
        if (time[0] == 0xFFF) break;
        time++;
        left++;
    }
    return left;
}
