#include "global.h"
#include "game/duel.h"

s32 CountCardInZones(enum CardId card, s32 exclude, u32 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 flags);

/* on a player's field, face-up and not negated */
s32 CountCardInEffect(u32 player, CardId16 card, s32 exclude) {
    return CountCardInZones(card, exclude, (u16)PLAYER_MASK(player),
                            ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                            STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 0);
}
