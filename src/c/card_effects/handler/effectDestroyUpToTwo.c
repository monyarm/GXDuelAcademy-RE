#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectDestroyUpToTwo(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i < args->target_count && i <= 1; i++) {
            if (CallCanTarget(args, args->targets[i]))
                SendCardToGraveyard(args->targets[i],
                                    CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    args->location);
        }
        ProcessCardActions();
    }
    return 0;
}
