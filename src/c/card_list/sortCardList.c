#include "global.h"
#include "structs/CardListData.h"
u16 IsFusionDeckShown(void);
u32 GetCardListCard(u16 list, s32 index);
void AddMonsterToLevelGroup(struct CardListHalf *list, u8 location, u16 index);
void AddToCardGroups(struct CardListHalf *list, u16 card, s32 index);
void AddFusionToCardGroups(struct CardListHalf *list, u16 card, s32 index);
void FastClearMemory(void *dst, u32 size);

/* puts every entry of the card list into its sort orders; Tokens have their own keys */
void SortCardList(u16 half) {
    struct CardListHalf *list = CardListData.lists;
    s32 i;

    if (!IsFusionDeckShown()) {
        FastClearMemory(list->group_counts, sizeof(list->group_counts));
        for (i = 0; i < list->count; i++) {
            /* the whole entry, once: its fields read separately load it again */
            u32 entry = *(u32 *)&CardListData.lists[0].entries[i];

            if ((((entry << 13) >> 24) & 127) - 100 <= 26)
                AddMonsterToLevelGroup(list, (entry << 13) >> 24, i);
            else AddToCardGroups(list, (entry << 21) >> 21, i);
        }
    } else {
        FastClearMemory(list->group_counts, sizeof(list->group_counts));
        for (i = 0; i < list->count; i++) AddFusionToCardGroups(list, GetCardListCard(half, i), i);
    }
}
