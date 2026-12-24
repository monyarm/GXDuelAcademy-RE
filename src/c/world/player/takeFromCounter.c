#include "global.h"
#include "structs/SaveData.h"

/* takes from one of the save's counters, down to 0; returns it */
u32 TakeFromCounter(u32 counter, u32 count) {
    if (counter > 40) counter = 40;
    if (SaveData.counters[counter].count < count) count = SaveData.counters[counter].count;
    SaveData.counters[counter].count -= count;
    if (SaveData.counters[counter].count == 0 && !SaveData.counters[counter].keep)
        SaveData.counters[counter].running = 0;
    return SaveData.counters[counter].count;
}
