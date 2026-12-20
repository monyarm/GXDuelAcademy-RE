#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectDragonSeeker(struct CardEffectArgs *args) {
    if (!(CARD_EFFECT_ARGS_NEGATED(args)) && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1 &&
        CanTargetDragonSeeker(args, args->target))
        DestroyCard(args->player, args->target, args->location);
    return 0;
}
