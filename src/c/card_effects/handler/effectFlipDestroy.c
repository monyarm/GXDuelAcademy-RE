#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

/* name: low confidence, shared by Medusa Worm; Swarm of Locusts; Swarm of Scarabs */
EffectHandlerStep16 EffectFlipDestroy(struct CardEffectArgs *args, s32 target) {
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->event != CARD_EFFECT_EVENT_FLIP_SUMMONED)
        return (EffectHandlerStep16)EffectTurnFaceDown(args, target);
    return (EffectHandlerStep16)EffectDestroyTarget(args, target);
}
