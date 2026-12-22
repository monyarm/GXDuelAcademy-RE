#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetBlastMagician(struct CardEffectArgs *args, u16 target) {

    if (LOCATION_CARD(target).face_up && LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER) {

        if ((u32)LOCATION_CARD(target).atk <= LOCATION_CARD(args->location).spell_counters * 700) return 1;
    }
    return 0;
}
