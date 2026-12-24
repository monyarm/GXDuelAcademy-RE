#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectShadowOfEyes(struct CardEffectArgs *args, u32 target) {
    if (!args->negated && ConditionOpponentSets(args, target))
        ChangeBattlePosition(args->player, args->event_value, 1, 0);
    return 0;
}
