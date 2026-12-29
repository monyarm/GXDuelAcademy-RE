#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void FastClearMemory(void *dst, s32 size);
u16 GetCardListCard(u32 list, s32 index);
s32 IsFusionMonster(u16 card);
void AddToCardGroups(struct CardListHalf *list, u16 card, u16 entry);
void AddFusionToCardGroups(struct CardListHalf *list, u16 card, u16 entry);

/* sorts the entries of a list into its groups; which: DECK_PART_MAIN only cards not all in the side deck, _SIDE only cards in it,
   _FUSION only Fusion Monsters (the others leave them out), else all */
void GroupCardListEntries(u16 half, DeckPart16 which) {
    struct CardListHalf *list = &CardListData.lists[half];
    s32 i;

    FastClearMemory(list->group_counts, sizeof(list->group_counts));
    for (i = 0; i < list->count; i++) {
        u16 card = GetCardListCard(half, i);
        u32 copies = list->entries[i].location;
        u32 side = list->entries[i].mark;
        u32 kept = side;

        switch (which) {
            case DECK_PART_MAIN:
                if (IsFusionMonster(card) || side == copies) continue;
                break;
            case DECK_PART_SIDE:
                if (IsFusionMonster(card)) continue;
                if (kept == 0) goto next;
                break;
            case DECK_PART_FUSION:
                if (IsFusionMonster(card)) AddFusionToCardGroups(list, card, i);
                continue;
        }
        AddToCardGroups(list, card, i);
    next:;
    }
}
