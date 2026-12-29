#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectRemoveTrap(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1 && CallCanTarget(args, args->targets[0])) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
