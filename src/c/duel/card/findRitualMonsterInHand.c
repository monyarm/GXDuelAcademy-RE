#include "global.h"
#include "structs/MapMenu.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/RitualEntry.h"

extern const struct RitualEntry ritual_table[];

/* where in a player's hand the monster of a Ritual is, LOCATION_NONE if it is not there */
s32 FindRitualMonsterInHand(s32 player, s32 ritual) {
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 location = Duelist[player].hand[i];
        if (card_number_to_id[LOCATION_CARD(location).card] == ritual_table[ritual].monster) return location;
    }
    return LOCATION_NONE;
}
