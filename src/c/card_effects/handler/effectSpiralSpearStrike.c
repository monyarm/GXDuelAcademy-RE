#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSpiralSpearStrike(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return 0;
    if (!(args->origin == ORIGIN_FACE_UP && args->event == CARD_EFFECT_EVENT_BATTLE_DAMAGE)) return 0;
    if (EffectContext.handler_step != EFFECT_HANDLER_STEP_127) {
        if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
            if ((u16)ConditionCanDraw(args, target)) {
                DrawCards(args->player, 2);
                return EFFECT_HANDLER_STEP_127;
            }
        }
    } else {
        RequestDiscard(args->player, 1, 0, 0);
        return EFFECT_HANDLER_STEP_126;
    }
    return 0;
}
