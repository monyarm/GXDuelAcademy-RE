#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 ConditionMinorGoblinOfficial(struct CardEffectArgs *args) {
    s32 v0;

    if (args->sub_event == 6 && args->event == 2) {
        return 1;
    } else {
        v0 = 0;

        if (Duelist[OPPONENT(args->player)].life_points <= 3000u) v0 = 1;
        return v0;
    }
}
