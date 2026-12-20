#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectDiscardOnBattleDamage(struct CardEffectArgs *args) {
    s32 v0;
    if (EffectContext.handler_step != 128) {
        v0 = 0;
    } else {
        F_08026ADC(OPPONENT(args->player), 1, 1);
        v0 = 10;
    }
    return v0;
}
