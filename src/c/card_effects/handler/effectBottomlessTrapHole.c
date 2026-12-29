#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBottomlessTrapHole(struct CardEffectArgs *args, s32 target)
{
    if (!args->negated && ConditionBottomlessTrapHole(args, target)) {
        CleanupCardActions();
        SendCardToGraveyard(args->event_value,
                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                            args->location);
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
