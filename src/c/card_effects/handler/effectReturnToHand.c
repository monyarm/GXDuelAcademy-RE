#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectReturnToHand(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0 && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        if (CallCanTarget(args, args->target) != 0) {
            CleanupCardActions();
            SendCardToGraveyard(args->target, 4, args->location);
            ProcessCardActions();
        }
    }
    return 0;
}
