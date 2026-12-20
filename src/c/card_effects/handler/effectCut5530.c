#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectCut5530(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) != 0 || EffectContext.handler_step != 128) {
        return 0;
    } else {
        F_08026970(OPPONENT(args->player), 9, 0, 0);
        return 127;
    }
}
