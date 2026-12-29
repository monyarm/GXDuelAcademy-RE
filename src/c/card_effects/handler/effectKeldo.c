#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectKeldo(struct CardEffectArgs *args)
{
    u8 *target;
    s32 i;
    enum Action action;
    if (!args->negated && args->target_count == 2) {
        CleanupCardActions();
        i = 0;
        target = args->targets;
        do {
            SendCardToGraveyard(target[i], CARD_DESTINATION_DECK_TOP, args->location);
            i = i + 1;
        } while (i <= 1);
        ProcessCardActions();
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
