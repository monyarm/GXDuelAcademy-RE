#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 ConditionChaosEnd(struct CardEffectArgs *args) {

    if (Duelist[args->player].removed_count <= 6u) {
        return 0;
    } else {
        return 1;
    }
}
