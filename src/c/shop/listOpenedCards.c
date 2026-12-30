#include "global.h"
#include "packs.h"
#include "structs/CardListData.h"
#include "structs/PackOpening.h"

void FastClearMemory(void *dst, u32 size);
u16 AddOpenedCardToList(u16 pack, u16 rarity, u16 card, u16 unk);

/* of the chosen pack, or of all */
void ListOpenedCards(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    Pack8 pack = PackOpening.pack;
    u8 all = pack == PACK_COUNT;
    s32 i;

    list->source = CARD_LIST_OTHER;
    list->count = 0;
    FastClearMemory(list->group_counts, sizeof(list->group_counts));
    for (i = 0; i < PackOpening.card_count; i++) {
        u8 from = PackOpening.cards[i].pack;

        if (all || from == pack) {
            u16 number = PackOpening.cards[i].card;

            AddOpenedCardToList(from, PackOpening.cards[i].rarity, number, PackOpening.cards[i].count);
        }
    }
    for (i = 0; i < CARD_GROUPS; i++) list->group_orders[i] = SORT_BY_ENTRY;
}
