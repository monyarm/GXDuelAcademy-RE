#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectBottomlessTrapHole(struct CardEffectArgs *args, s32 a1) {
    if (!CARD_EFFECT_ARGS_NEGATED(args) && ConditionBottomlessTrapHole(args, a1)) {
        CleanupCardActions();
        SendCardToGraveyard(args->unk_4, args->player << 15 | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                            args->location);
        ProcessCardActions();
    }
    return 0;
}
