#include "global.h"
#include "structs/SaveData.h"

/* takes some of an item (0..40) from the player; returns how many are left */
u32 F_080E6C4C(u32 id, u32 count) {
    if (id > 40) id = 40;
    if (SaveData.card_counts[id].count < count) count = SaveData.card_counts[id].count;
    SaveData.card_counts[id].count -= count;
    if (SaveData.card_counts[id].count == 0 && !SaveData.card_counts[id].unk_0_2)
        SaveData.card_counts[id].unk_0_0 = 0;
    return SaveData.card_counts[id].count;
}
