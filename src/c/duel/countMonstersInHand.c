#include "global.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* the number of monsters in a player's hand */
s32 CountMonstersInHand(s32 player) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u8 location = Duelist[player].hand[i];
        if (location != LOCATION_NONE && CARD_STATS_IS_MONSTER(card_stats[LOCATION_U8_CARD(location).card]))
            count++;
    }
    return count;
}
