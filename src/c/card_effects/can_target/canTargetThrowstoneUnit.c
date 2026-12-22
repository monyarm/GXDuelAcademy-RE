#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetThrowstoneUnit(struct CardEffectArgs *args, u16 target) {

    if (target != LOCATION_NONE) {

        if (target != args->location) {
            if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up &&
                (u32)LOCATION_CARD(target).def <= LOCATION_CARD(args->location).atk)
                return 1;
        }
    }
    return 0;
}
