#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"

s32 EffectMinorGoblinOfficial(struct CardEffectArgs *args, u32 a1) {
    if (CARD_EFFECT_ARGS_IS(args, 6, STANDBY_PHASE)) {
        if (!CARD_EFFECT_ARGS_NEGATED(args)) {
            if ((TestCardFlagAt(args->location, CARD_FLAG_UNK_11) << 16) == 0) {
                InflictDamage(OPPONENT(args->player), 500);
            }
        }
        return 0;
    } else {
        return (u16)EffectPassive(args, a1);
    }
}
