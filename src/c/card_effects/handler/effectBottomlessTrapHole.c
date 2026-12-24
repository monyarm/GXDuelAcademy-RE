#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectBottomlessTrapHole(struct CardEffectArgs *args, s32 a1) {
    if (!args->negated && ConditionBottomlessTrapHole(args, a1)) {
        CleanupCardActions();
        SendCardToGraveyard(args->event_value,
                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                            args->location);
        ProcessCardActions();
    }
    return 0;
}
