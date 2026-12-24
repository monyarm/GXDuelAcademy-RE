#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectDestroySummoned(struct CardEffectArgs *args, s32 a1) {
    if (!args->negated && ConditionOpponentSummon(args, a1))
        DestroyCard(args->player, args->event_value, args->location);
    return 0;
}
