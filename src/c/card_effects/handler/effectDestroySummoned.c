#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectDestroySummoned(struct CardEffectArgs *args, s32 a1) {
    if (!(CARD_EFFECT_ARGS_NEGATED(args)) && ConditionOpponentSummon(args, a1))
        DestroyCard(args->player, args->unk_4, args->location);
    return 0;
}
