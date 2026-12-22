#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectDDDynamite(struct CardEffectArgs *args) {

    if (!args->negated) {
        InflictDamage(OPPONENT(args->player), Duelist[OPPONENT(args->player)].removed_count * 5 * 60);
    }
    return 0;
}
