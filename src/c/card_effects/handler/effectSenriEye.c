#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSenriEye(struct CardEffectArgs *args)
{

    if (args->negated) return 0;
    if (!(args->origin == ORIGIN_FACE_UP && args->event == 2)) return 0;
    if (Duelist[OPPONENT(args->player)].deck_count != 0) {
        if (EffectContext.handler_step != EFFECT_HANDLER_STEP_127) {
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
                PayLifePoints(args->player, 100);
                return EFFECT_HANDLER_STEP_127;
            }
        } else {
            ShowCardDetailsAt(Duelist[OPPONENT(args->player)].deck[0]);
            return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
