#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBookOfTaiyou(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0 && FIELD(args->unk_8, 0, 4) == 1) {
        v0 = args->target;
        if (CallCanTarget(args, v0) != 0) ChangeBattlePosition(args->player, v0, 1, 1);
    }
    return 0;
}
