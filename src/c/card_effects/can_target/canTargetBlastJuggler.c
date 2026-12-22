#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetBlastJuggler(struct CardEffectArgs *args, u16 target) {
    if (target != LOCATION_NONE) {
        if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && target != args->location &&
            LOCATION_CARD(target).face_up && LOCATION_CARD(target).atk <= 1000u)
            return 1;
    }
    return 0;
}
