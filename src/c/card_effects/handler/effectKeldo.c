#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectKeldo(struct CardEffectArgs *args) {
    u8 *target;
    s32 i;
    s32 action;
    if (!CARD_EFFECT_ARGS_NEGATED(args) && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 2) {
        CleanupCardActions();
        i = 0;
        target = &args->target;
        do {
            SendCardToGraveyard(target[i], CARD_DESTINATION_DECK, args->location);
            i = i + 1;
        } while (i <= 1);
        ProcessCardActions();
        if (args->player == 0) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return 0;
}
