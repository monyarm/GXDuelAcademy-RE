#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectReload(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        s32 count = Duelist[args->player].hand_count;
        CleanupCardActions();
        for (i = 0; i < count; i++)
            SendCardToGraveyard(Duelist[args->player].hand[i], CARD_DESTINATION_DECK_TOP, args->location);
        ProcessCardActions();
        QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
        DrawCards(args->player, count);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
