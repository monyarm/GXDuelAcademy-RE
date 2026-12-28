#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 ConditionMinorGoblinOfficial(struct CardEffectArgs *args) {
    s32 result;

    if (args->origin == ORIGIN_FACE_UP && args->event == 2) {
        return 1;
    } else {
        result = 0;

        if (Duelist[OPPONENT(args->player)].life_points <= 3000u) result = 1;
        return result;
    }
}
