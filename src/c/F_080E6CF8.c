#include "global.h"
#include "structs/SaveData.h"

void F_080E6CF8(u32 i, u32 count, u16 a, u16 keep) {
    if (a == 1) SaveData.card_counts[i].unk_0_1 = 1;
    else SaveData.card_counts[i].unk_0_1 = 0;
    if (keep == 1) SaveData.card_counts[i].unk_0_2 = 1;
    else SaveData.card_counts[i].unk_0_2 = 0;
    SaveData.card_counts[i].count = count;
    SaveData.card_counts[i].unk_0_0 = 1;
}
