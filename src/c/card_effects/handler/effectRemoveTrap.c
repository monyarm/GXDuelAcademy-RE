#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectRemoveTrap(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1 && CallCanTarget(args, args->targets[0])) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            (args->player & 1) << 15 | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
    }
    return 0;
}
