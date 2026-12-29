#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

void ResetCardStats(u8 location);
void ClearCardFlag(u32 player, u32 slot, enum CardFlag flag);

void AddCardToRemoved(u8 location) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    u8 count = Duelist[player].removed_count; /* unused, but the original loads it */

    ResetCardStats(location);
    ClearCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT);
    Duelist[player].removed[Duelist[player].removed_count] = location;
    Duelist[player].cards[slot].zone = PLAYER_ZONE(player, ZONE_REMOVED);
    Duelist[player].cards[slot].zone_index = Duelist[player].removed_count;
    Duelist[player].removed_count++;
    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_HOMUNCULUS_THE_ALCHEMIC_BEING)
        LOCATION_CARD(location).effect_value = CARD_STATS_ATTRIBUTE(card_stats[LOCATION_CARD(location).card]);
}
