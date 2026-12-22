#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 ConditionDDDynamite(struct CardEffectArgs *args) {

    if (Duelist[OPPONENT(args->player)].removed_count != 0) {
        return 1;
    } else {
        return 0;
    }
}
