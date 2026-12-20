#include "global.h"
#include "game/duel.h"

s32 CountCardInZones(u16, s32, u32, s32, s32, s32);
s32 CountFaceUpMonsters(s32 player, u16 card, s32 exclude) {
    return CountCardInZones(card, exclude, (u16)PLAYER_MASK(player), ZONE_MASK_MONSTER,
                            STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0);
}
