#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void GroupCardListEntries(u16 half, u16);
void AddToCardGroups(struct CardListHalf *list, u16 card, u16 index);

void F_080AAA5C(u16 half) {
    struct CardListHalf *list = &CardListData.unk_0[half];
    s32 i;

    if (list->unk_70BC_0 == 1) GroupCardListEntries(half, CardListScreen.unk_180C_5);
    FastClearMemory(list->unk_12C0, sizeof(list->unk_12C0));
    for (i = 0; i < list->count; i++) AddToCardGroups(list, GetCardListCard(half, i), i);
}
