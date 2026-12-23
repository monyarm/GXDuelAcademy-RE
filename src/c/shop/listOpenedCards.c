#include "global.h"
#include "packs.h"
#include "structs/CardListData.h"
#include "structs/PackOpening.h"

void FastClearMemory(void *dst, u32 size);
u16 AddOpenedCardToList(u16 pack, u16 rarity, u16 card, u16 unk);

/* lists the opened cards of the chosen pack, or of all */
void ListOpenedCards(void) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    u8 pack = PackOpening.pack;
    u8 all = pack == PACK_COUNT;
    s32 i;

    list->unk_70BC_0 = 5;
    list->count = 0;
    FastClearMemory(list->unk_12C0, sizeof(list->unk_12C0));
    for (i = 0; i < PackOpening.card_count; i++) {
        u8 from = PackOpening.cards[i].pack;

        if (all || from == pack) {
            u16 number = PackOpening.cards[i].card;

            AddOpenedCardToList(from, PackOpening.cards[i].rarity, number, PackOpening.cards[i].unk_0_22);
        }
    }
    for (i = 0; i < 10; i++) list->unk_70A8[i] = 9;
}
