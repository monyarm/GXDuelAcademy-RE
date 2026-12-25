#include "global.h"
#include "structs/CardListData.h"
#include "structs/RelatedCards.h"

u16 CardIdToNumber(u16 card);
u16 CanMoveRelatedCards(u32 from, u32 side, u32 count, struct CardListEntry *entries);

u16 CanMoveWithRelatedCards(struct RelatedCards *related, u16 player, u16 copy, u16 card) {
    struct CardListEntry entries[7];
    u16 count = 1;
    s32 i, j;

    entries[0].card = card;
    entries[0].location = 1;
    for (i = 0; i < related->count; i++) {
        u16 number = CardIdToNumber(related->cards[i]);

        for (j = 0; j <= i; j++) {
            if (entries[j].card == number) {
                entries[j].location++;
                break;
            }
        }
        if (j == i + 1) {
            entries[i + 1].card = number;
            entries[i + 1].location = 1;
            count++;
        }
    }
    return CanMoveRelatedCards(copy, player, count, entries);
}
