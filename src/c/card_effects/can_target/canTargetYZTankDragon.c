#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetYZTankDragon(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).face_up) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != OPPONENT(args->player) ||
        LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER)
        return 0;
    return 1;
}
