#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4089(struct CardEffectArgs *args)
{
    s32 player, slot;
    if (!args->negated) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                          CARD_FLAG_ONCE_PER_TURN_EFFECT);
        for (player = 0; player <= 1; player++) {
            for (slot = 0; slot <= 4; slot++) {
                if (GetMonsterCardNumber(player, slot) && IsMonsterFaceUp(player, slot))
                    GetCurrentRace(player, slot);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
