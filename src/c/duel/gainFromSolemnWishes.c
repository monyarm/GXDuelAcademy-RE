#include "global.h"
#include "game/duel.h"
#include "card_ids.h"

s32 FindCardInZones(s32, s32, u32, s32, s32, s32, u8 *); /* extern */
s32 QueueHighlightCard(s32, u8);                         /* extern */
s32 GainLifePoints(s32, s32);                            /* extern */

void GainFromSolemnWishes(s32 arg0) {
    u8 spC;
    s32 temp_r0;

    temp_r0 = FindCardInZones(CARD_SOLEMN_WISHES, LOCATION_NONE, (u32)(0x10000 << arg0) >> 0x10,
                              ZONE_MASK_SPELL_TRAP, STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0, &spC);
    if ((temp_r0 > 0) && (spC != 0xFF)) {
        QueueHighlightCard(arg0, spC);
        GainLifePoints(arg0, temp_r0 * 0x1F4);
    }
}
