#include "global.h"
#include "game/card.h"
#include "game/same_name_cards.h"

u32 IsSameNameCard(u16 a, u16 b) {
    u32 i;

    if (a == b) return 1;
    for (i = 0; i < SAME_NAME_CARD_PAIRS; i++) {
        if (card_number_to_id[a] == same_name_cards[i].card &&
            card_number_to_id[b] == same_name_cards[i].other)
            return 1;
        if (card_number_to_id[b] == same_name_cards[i].card &&
            card_number_to_id[a] == same_name_cards[i].other)
            return 1;
    }
    return 0;
}
