#include "global.h"
#include "structs/SaveData.h"

/* up to 0x1FFF; returns it */
u32 AddToCounter(enum Counter counter, u32 count) {
    if (counter > 40) counter = 40;
    if (SaveData.counters[counter].count + count > 0x1FFF) count = 0x1FFF - SaveData.counters[counter].count;
    SaveData.counters[counter].count += count;
    return SaveData.counters[counter].count;
}
