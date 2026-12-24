#include "global.h"
#include "game/card.h"
#include "game/same_name_cards.h"

u16 CardIdToNumber(u16 id);

/* the n-th other card with the card's name, 0 when there are not that many */
u32 GetNthSameNameCard(u16 card, u16 n) {
    u16 found = 0;
    u32 i;

    for (i = 0; i < SAME_NAME_CARD_PAIRS; i++) {
        if (card_number_to_id[card] == same_name_cards[i].card) {
            if (found == n) return CardIdToNumber(same_name_cards[i].other);
            found++;
        }
    }
    return 0;
}
