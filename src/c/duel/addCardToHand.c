#include "global.h"
#include "card_ids.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

void ResetCardStats(u8 location);
void ClearCardFlag(u32 player, u32 slot, enum CardFlag flag);

void AddCardToHand(s32 player, u8 location) {
    s32 owner = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);

    if (Duelist[player].hand_count > 126u) return;
    Duelist[owner].cards[slot].zone = PLAYER_ZONE(player & 1, ZONE_HAND);
    Duelist[owner].cards[slot].zone_index = Duelist[player].hand_count;
    Duelist[player].hand[Duelist[player].hand_count] = location;
    Duelist[player].hand_count = (u16)(Duelist[player].hand_count + 1);
    ResetCardStats(location);
    ClearCardFlag(owner, slot, CARD_FLAG_PROPERLY_SUMMONED);
    if (card_number_to_id[Duelist[owner].cards[slot].card] == CARD_HOMUNCULUS_THE_ALCHEMIC_BEING)
        Duelist[owner].cards[slot].effect_value =
            CARD_STATS_ATTRIBUTE(card_stats[Duelist[owner].cards[slot].card]);
}
