#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "game/card.h"

/* by its Konami id */
s32 CountCardInHand(u32 player, u32 id) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        if (card_number_to_id[LOCATION_CARD(Duelist[player].hand[i]).card] == id) count++;
    }
    return count;
}
