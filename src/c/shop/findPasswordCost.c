#include "global.h"
#include "structs/PasswordCost.h"
#include "game/card.h"

/* -1 if the card has none */
s32 FindPasswordCost(u16 card) {
    s32 id = card_number_to_id[card];
    s32 low = 0;
    s32 high = 74;

    for (;;) {
        s32 middle = (low + high) / 2;
        s32 found = password_costs[middle].id;

        if (found == id) return middle;
        if (password_costs[low].id == id) return low;
        if (password_costs[high].id == id) return high;
        if (low == high) return -1;
        if (id > found) low = middle;
        if (id < found) high = middle;
        if ((low + high) / 2 == middle) low = high;
    }
}
