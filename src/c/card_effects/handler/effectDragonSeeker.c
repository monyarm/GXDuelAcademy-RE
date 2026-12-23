#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectDragonSeeker(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1 && CanTargetDragonSeeker(args, args->targets[0]))
        DestroyCard(args->player, args->targets[0], args->location);
    return 0;
}
