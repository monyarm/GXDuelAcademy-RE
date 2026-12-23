#include "global.h"
#include "structs/SaveData.h"

/* adds to one of the save's counters, up to 0x1FFF; returns it */
u32 F_080E6CAC(u32 id, u32 count) {
    if (id > 40) id = 40;
    if (SaveData.card_counts[id].count + count > 0x1FFF) count = 0x1FFF - SaveData.card_counts[id].count;
    SaveData.card_counts[id].count += count;
    return SaveData.card_counts[id].count;
}
