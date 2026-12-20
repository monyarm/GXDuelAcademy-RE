#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectDragonSeeker(struct CardEffectArgs *args) {
    if (!(CARD_EFFECT_ARGS_NEGATED(args)) && (args->unk_8 & 15) == 1 &&
        CanTargetDragonSeeker(args, args->unk_9))
        DestroyCard(args->player, args->unk_9, args->location);
    return 0;
}
