#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

void ResetCardStats(u8 location);
void ClearCardFlag(u32 player, u32 slot, u32 flag);

/* adds a card to its owner's Graveyard */
void AddCardToGraveyard(u8 location) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    u8 count = Duelist[player].graveyard_count; /* unused, but the original loads it */

    ResetCardStats(location);
    switch (card_number_to_id[Duelist[player].cards[slot].card]) {
        case CARD_ORD_5489:
        case CARD_ORD_6101:
            break;
        default:
            ClearCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT);
    }
    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_HOMUNCULUS_THE_ALCHEMIC_BEING)
        LOCATION_CARD(location).effect_value = CARD_STATS_ATTRIBUTE(card_stats[LOCATION_CARD(location).card]);
    Duelist[player].graveyard[Duelist[player].graveyard_count] = location;
    Duelist[player].cards[slot].zone = player << 7 | ZONE_GRAVEYARD;
    Duelist[player].cards[slot].zone_index = Duelist[player].graveyard_count;
    Duelist[player].graveyard_count++;
}
