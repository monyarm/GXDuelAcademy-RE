#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetOverpoweringEye(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player &&
        (u32)LOCATION_CARD(target).atk <= 2000 && LOCATION_CARD(target).race == TYPE_ZOMBIE)
        return LOCATION_CARD(target).face_up;
    return 0;
}
