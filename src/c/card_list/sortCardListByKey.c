#include "global.h"
#include "structs/CardListData.h"

u32 F_080B72D4(u32 key, u32 b);
void SortCardListRange(u32 list, u16 *rows, u32 first, s32 last, u32 e);

/* numbers the rows first, so that equal ones keep their order */
void SortCardListByKey(u16 list, s32 group, u32 key, u16 e) {
    struct CardListHalf *half = &CardListData.lists[list];
    s32 i;

    CardListData.unk_E190 = F_080B72D4(key, 0);
    if (CardListData.unk_E190 == 0) return;
    for (i = 0; i < half->group_counts[group]; i++) half->entries[half->groups[group][i]].count = i;
    SortCardListRange(list, half->groups[group], 0, half->group_counts[group] - 1, e);
}
