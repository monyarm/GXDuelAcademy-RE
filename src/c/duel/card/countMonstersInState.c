#include "global.h"
#include "game/duel.h"

s32 CountMonstersInState(u32 player, u16 only_face_up, u16 only_attack) {
    enum CardStateMask states = STATE_FACE_UP | STATE_ATTACK;

    if (!only_face_up) states = STATE_FACE_UP | STATE_ATTACK | STATE_FACE_DOWN;
    if (!only_attack) states |= STATE_DEFENSE;
    return CountCardInZones(0, LOCATION_NONE, (u16)PLAYER_MASK(player), ZONE_MASK_MONSTER, states, 0);
}
