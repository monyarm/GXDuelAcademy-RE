#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectRemoveTrap(struct CardEffectArgs *args) {
    if (!CARD_EFFECT_ARGS_NEGATED(args) && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1 &&
        CallCanTarget(args, args->target)) {
        CleanupCardActions();
        SendCardToGraveyard(args->target,
                            (args->player & 1) << 15 | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
    }
    return 0;
}
