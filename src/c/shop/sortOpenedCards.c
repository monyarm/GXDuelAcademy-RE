#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/PackOpening.h"

/* u32 rarity: the original does not narrow it here */
u16 InsertOpenedCard(struct OpenedCard *cards, u16 first, u16 count, u16 pack, u32 rarity, u16 card);

/* the rarest first, those of a rarity by pack and card */
void SortOpenedCards(void) {
    struct OpenedCard sorted[MAX_OPENED_CARDS];
    u16 count, first;
    s32 rarity, i;

    FastClearMemory(sorted, sizeof sorted);
    count = 0;
    for (rarity = 4; rarity >= 0; rarity--) {
        first = count;
        for (i = 0; i < PackOpening.card_count; i++) {
            u16 pack = PackOpening.cards[i].pack;
            u16 card_rarity = PackOpening.cards[i].rarity;
            u16 number = PackOpening.cards[i].card;

            if (card_rarity == rarity && InsertOpenedCard(sorted, first, count, pack, rarity, number))
                count++;
        }
    }
    LoadDataInWordChuncks(PackOpening.cards, sorted, sizeof sorted);
    PackOpening.card_count = count;
}
