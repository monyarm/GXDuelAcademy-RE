#include "global.h"
#include "game/duel.h"

s32 CountCardInZones(s32, s32, u32, s32, s32, s32);
unsigned long F_08010BEC(s32 arg0) {
    CountCardInZones(0, LOCATION_NONE, (u16)PLAYER_MASK(arg0), ZONE_MASK_MONSTER,
                     STATE_FACE_DOWN | STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0);
}
