#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080AA968(u16 half, u16);
void F_080AA648(struct CardListHalf *list, u16 card, u16 index);

void F_080AAA5C(u16 half) {
    struct CardListHalf *list = &CardListData.unk_0[half];
    s32 i;

    if (list->unk_70BC_0 == 1) F_080AA968(half, CardListScreen.unk_180C_5);
    FastClearMemory(list->unk_12C0, sizeof(list->unk_12C0));
    for (i = 0; i < list->count; i++) F_080AA648(list, GetCardListCard(half, i), i);
}
