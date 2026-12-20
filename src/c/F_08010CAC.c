#include "global.h"
#include "game/duel.h"

s32 CountCardInZones(u16, s32, u32, s32, s32, s32);
volatile int F_08010CAC(s32 arg0, u16 arg1, s32 arg2) {
    CountCardInZones(arg1, arg2, (u16)PLAYER_MASK(arg0),
                     ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                     STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0);
}
