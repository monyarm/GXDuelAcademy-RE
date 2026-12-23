#include "global.h"
#include "structs/CardListData.h"

u32 F_080B72D4(u32 key, u32 b);
void SortCardListRange(u32 list, u16 *rows, u32 first, s32 last, u32 e);

/* sorts a list by a key: numbers the rows first, so that equal ones keep their order */
void SortCardListByKey(u16 list, s32 sort, u32 key, u16 e) {
    struct CardListHalf *half = &CardListData.unk_0[list];
    s32 i;

    CardListData.unk_E190 = F_080B72D4(key, 0);
    if (CardListData.unk_E190 == 0) return;
    for (i = 0; i < half->unk_12C0[sort]; i++) half->entries[half->unk_12E8[sort][i]].count = i;
    SortCardListRange(list, half->unk_12E8[sort], 0, half->unk_12C0[sort] - 1, e);
}
