#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSelfDestructButton(struct CardEffectArgs *args)
{
    if (!args->negated) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_DAMAGE),
                          WORD_PARAMS(Duelist[args->player].life_points));
        QueueActionParams(PLAYER_ACTION(!args->player, ACTION_DAMAGE),
                          WORD_PARAMS(Duelist[OPPONENT(args->player)].life_points));
    }
    return EFFECT_HANDLER_STEP_DONE;
}
