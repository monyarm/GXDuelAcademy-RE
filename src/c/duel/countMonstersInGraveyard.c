#include "global.h"
#include "structs/TextState.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/duel.h"
extern const u32 card_stats[];

/* how many monsters are in a player's Graveyard */
s32 CountMonstersInGraveyard(s32 player) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < Duelist[player].graveyard_count; i++) {
        u8 location = Duelist[player].graveyard[i];

        if (location != LOCATION_NONE && CARD_STATS_IS_MONSTER(card_stats[LOCATION_U8_CARD(location).card]))
            count++;
    }
    return count;
}
