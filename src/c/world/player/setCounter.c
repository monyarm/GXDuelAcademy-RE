#include "global.h"
#include "counters.h"
#include "structs/SaveData.h"

STATIC_ASSERT(COUNTER_COUNT <= sizeof(SaveData.counters) / sizeof(SaveData.counters[0]),
              counters_do_not_fit_the_save);

void SetCounter(u32 counter, u32 count, u16 daily, u16 keep) {
    if (daily == 1) SaveData.counters[counter].daily = 1;
    else SaveData.counters[counter].daily = 0;
    if (keep == 1) SaveData.counters[counter].keep = 1;
    else SaveData.counters[counter].keep = 0;
    SaveData.counters[counter].count = count;
    SaveData.counters[counter].running = 1;
}
