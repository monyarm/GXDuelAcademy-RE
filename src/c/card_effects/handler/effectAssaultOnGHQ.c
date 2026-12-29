#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

u16 CanTargetSummonedMonster(struct CardEffectArgs *args, u32 target);
enum EffectHandlerStep EffectAssaultOnGHQ(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated && args->target_count == 1 && CanTargetSummonedMonster(args, args->targets[0])) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        for (i = 0; i <= 1 && i < Duelist[OPPONENT(args->player)].deck_count; i++)
            SendCardToGraveyard(Duelist[OPPONENT(args->player)].deck[i],
                                CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_GRAVEYARD, args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
