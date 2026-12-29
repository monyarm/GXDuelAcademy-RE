#include "global.h"
#include "game/duel.h"

s32 CountCardInZones(enum CardId, s32, u32, enum ZoneMask, enum CardStateMask, s32);
s32 CountFaceUpCards(s32 player, u16 card, s32 exclude) {
    return CountCardInZones(card, exclude, (u16)PLAYER_MASK(player),
                            ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                            STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0);
}
