#include "global.h"
#include "structs/SaveData.h"

s32 CountOpenTimedDuels(void) {
    s32 count = 0;
    u32 i;

    for (i = 0; i <= 99; i++) {
        if (SaveData.timed_duels[i].open) count++;
    }
    return count;
}
