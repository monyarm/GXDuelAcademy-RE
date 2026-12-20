#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectReturnToHand(struct CardEffectArgs *args) {
    if (!CARD_EFFECT_ARGS_NEGATED(args) && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        if (CallCanTarget(args, args->target) != 0) {
            CleanupCardActions();
            SendCardToGraveyard(args->target, CARD_DESTINATION_HAND, args->location);
            ProcessCardActions();
        }
    }
    return 0;
}
