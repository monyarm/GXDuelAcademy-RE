#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectTempStatBoost(struct CardEffectArgs *args) {
    u8 n, idx;
    if (CARD_EFFECT_ARGS_NEGATED(args)) return 0;
    n = args->unk_8 & 15;
    if (n != 1) return 0;
    idx = args->unk_9;
    if (CallCanTarget(args, idx)) {
        F_0801A5BC(args->player, args->location, idx, 4);
        QueueActionParam(args->player ? ACTION_PLAYER_1 | 3 : 3, idx);
    }
    return 0;
}
