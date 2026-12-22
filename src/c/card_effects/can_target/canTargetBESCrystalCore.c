#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetBESCrystalCore(struct CardEffectArgs *args, u16 target) {

    if (target != LOCATION_NONE) {

        if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER &&
            LOCATION_PLAYER(LOCATION_CARD(target).zone) == OPPONENT(args->player) &&
            !LOCATION_CARD(target).defense_position && LOCATION_CARD(target).face_up)
            return 1;
    }
    return 0;
}
