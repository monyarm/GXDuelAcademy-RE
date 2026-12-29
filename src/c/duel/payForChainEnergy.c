#include "global.h"
#include "game/duel.h"
#include "card_ids.h"

s32 FindCardInZones(enum CardId card, s32 except, u16 players, enum ZoneMask zones, enum CardStateMask states,
                    s32 first_only, u8 *location);
s32 QueueHighlightCard(s32 player, u8 location);
s32 PayLifePoints(s32 player, s32 amount);

void PayForChainEnergy(s32 player) {
    u8 location = LOCATION_NONE;
    s32 count = FindCardInZones(CARD_CHAIN_ENERGY, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0, &location);

    if (count > 0 && location != LOCATION_NONE) {
        QueueHighlightCard(player, location);
        PayLifePoints(player, count * 500);
    }
}
