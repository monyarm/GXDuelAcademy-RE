#include "global.h"
#include "structs/SaveData.h"

/* adds to one of the save's counters, up to 0x1FFF; returns it */
u32 AddToCounter(u32 counter, u32 count) {
    if (counter > 40) counter = 40;
    if (SaveData.counters[counter].count + count > 0x1FFF) count = 0x1FFF - SaveData.counters[counter].count;
    SaveData.counters[counter].count += count;
    return SaveData.counters[counter].count;
}
