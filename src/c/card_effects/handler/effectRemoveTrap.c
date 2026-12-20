#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectRemoveTrap(struct CardEffectArgs *args) {
    if (!(CARD_EFFECT_ARGS_NEGATED(args)) && (args->unk_8 & 15) == 1 && CallCanTarget(args, args->unk_9)) {
        CleanupCardActions();
        SendCardToGraveyard(args->unk_9, (args->player & 1) << 15 | 65, args->location);
        ProcessCardActions();
    }
    return 0;
}
