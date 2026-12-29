#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4468(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch ((u32)args->origin) {
            case ORIGIN_GRAVEYARD:
                InflictDamage(args->player, 5000);
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
            case ORIGIN_MONSTER:
                GainLifePoints(args->player, 3000);
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
