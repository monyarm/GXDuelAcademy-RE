#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Medusa Worm; Swarm of Locusts; Swarm of Scarabs */
s32 EffectFlipDestroy(struct CardEffectArgs *args, s32 target) {
    if (args->negated) return 0;
    if (args->event != CARD_EFFECT_EVENT_FLIP_SUMMONED) return (u16)EffectTurnFaceDown(args, target);
    return (u16)EffectDestroyTarget(args, target);
}
