#include "global.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CanActivateOutsideChain(u32 player, u32 location);
u16 AiWantsToActivate(u32 player, u32 location);
u16 HasTargetForAi(u32 location);
u16 CardIdToNumber(u16 id);
u16 HasZoneForSpellTrap(u32 player, u16 card);

/* the location of a card with that Konami id in the hand that the AI wants to activate, or LOCATION_NONE */
s32 FindHandCardForAi(s32 player, u16 id) {
    s32 i;

    if (HasZoneForSpellTrap(player, CardIdToNumber(id))) {
        for (i = 0; i < Duelist[player].hand_count; i++) {
            u32 location = Duelist[player].hand[i];
            u32 card = LOCATION_U8_CARD(location).card;

            if (card_number_to_id[card] != id) continue;
            if (!CanActivateOutsideChain(player, location) || !AiWantsToActivate(player, location)) continue;
            if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_EQUIP) {
                if (HasTargetForAi(location)) return (u16)location;
            } else return location;
        }
    }
    return LOCATION_NONE;
}
