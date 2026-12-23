#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"
extern const struct
{
    u16 unk_0;
    u16 id;
    u32 cost;
} password_costs[];

/* the entry of a card in the password machine's price list; -1 if it has none */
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
