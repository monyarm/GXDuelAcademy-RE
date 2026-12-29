#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut5152(struct CardEffectArgs *args, u32 target)
{
    s32 i;
    if (!args->negated && args->target_count == 1) {
        s32 count = Duelist[args->player].hand_count;
        if (ConditionHandNotEmpty(args, target) && CanTargetCut5152(args, args->targets[0])) {
            CleanupCardActions();
            SendCardToGraveyard(args->targets[0], CARD_DESTINATION_DECK_TOP, args->location);
            for (i = 0; i < count; i++)
                SendCardToGraveyard(Duelist[args->player].hand[i], CARD_DESTINATION_DECK_TOP, args->location);
            ProcessCardActions();
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            DrawCards(args->player, count);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
