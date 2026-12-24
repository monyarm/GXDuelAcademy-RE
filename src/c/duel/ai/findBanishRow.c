#include "global.h"
#include "game/card.h"
#include "structs/BanishCost.h"

/* the card's place in banish_costs, -1 when it has none */
s32 FindBanishRow(u16 card) {
    s32 row = -1;
    u32 i;

    for (i = 0; row == -1 && i < 12; i++)
        if (banish_costs[i].card == card_number_to_id[card]) row = i;
    return row;
}
