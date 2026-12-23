#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectShadowOfEyes(struct CardEffectArgs *args, u32 target) {
    if (!args->negated && ConditionOpponentSets(args, target))
        ChangeBattlePosition(args->player, args->unk_4, 1, 0);
    return 0;
}
