#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectReturnToHand(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1) {
        if (CallCanTarget(args, args->targets[0]) != 0) {
            CleanupCardActions();
            SendCardToGraveyard(args->targets[0], CARD_DESTINATION_HAND, args->location);
            ProcessCardActions();
        }
    }
    return 0;
}
