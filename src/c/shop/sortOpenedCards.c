#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/PackOpening.h"

/* PackOpening's cards */
struct OpenedCards
{
    struct OpenedCard cards[1485];
};

u16 F_080D2754(struct OpenedCards *out, u16 first, u16 count, u16 pack, u32 rarity, u32 card);

/* sorts the opened cards by rarity, the rarest first, those of a rarity by pack and card */
void SortOpenedCards(void) {
    struct OpenedCards sorted;
    u16 count, first;
    s32 rarity, i;

    FastClearMemory(&sorted, sizeof sorted);
    count = 0;
    for (rarity = 4; rarity >= 0; rarity--) {
        first = count;
        for (i = 0; i < PackOpening.card_count; i++) {
            u16 pack = PackOpening.cards[i].pack;
            u16 card_rarity = PackOpening.cards[i].rarity;
            u16 number = PackOpening.cards[i].card;

            if (card_rarity == rarity && F_080D2754(&sorted, first, count, pack, rarity, number)) count++;
        }
    }
    LoadDataInWordChuncks(&PackOpening, &sorted, sizeof sorted);
    PackOpening.card_count = count;
}
