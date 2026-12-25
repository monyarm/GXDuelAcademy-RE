#include "global.h"
#include "game/card.h"
#include "structs/CardEffect.h"

/* the place of the card in card_effect_table, -1 if it has none */
s32 FindCardEffect(u16 card) {
    s32 low = 0;
    s32 high = 900;
    u16 id = card_number_to_id[card];

    for (;;) {
        s32 middle = (low + high) / 2;
        u16 found = card_effect_table[middle].card;

        if (id == found) return middle;
        if (id == card_effect_table[low].card) return low;
        if (id == card_effect_table[high].card) return high;
        if (low == high) return -1;
        if (id > found) low = middle;
        if (id < found) high = middle;
        if ((low + high) / 2 == middle) low = high;
    }
}
