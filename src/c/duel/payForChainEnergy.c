#include "global.h"
#include "game/duel.h"
#include "card_ids.h"

s32 FindCardInZones(s32, s32, s32, s32, s32, s32, u8 *); /* extern */
s32 QueueHighlightCard(s32, u8);                         /* extern */
s32 PayLifePoints(s32, s32);                             /* extern */

void PayForChainEnergy(s32 arg0) {
    u8 spC;
    s32 temp_r0;

    spC = 0xFF;
    temp_r0 = FindCardInZones(CARD_CHAIN_ENERGY, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                              STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0, &spC);
    if ((temp_r0 > 0) && (spC != 0xFF)) {
        QueueHighlightCard(arg0, spC);
        PayLifePoints(arg0, temp_r0 * 0x1F4);
    }
}
