#include "global.h"
#include "structs/SaveData.h"

/* starts one of the save's counters */
void SetCounter(u32 counter, u32 count, u16 daily, u16 keep) {
    if (daily == 1) SaveData.counters[counter].daily = 1;
    else SaveData.counters[counter].daily = 0;
    if (keep == 1) SaveData.counters[counter].keep = 1;
    else SaveData.counters[counter].keep = 0;
    SaveData.counters[counter].count = count;
    SaveData.counters[counter].running = 1;
}
