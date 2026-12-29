#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4435(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                QueueLinkCardOrZone(args->player, LOCATION_CARD(args->location).card, args->location,
                                    LOW_BYTE(DUEL_FIELD->select.answers[0]) << 8 | CARD_LINK_THIS_TURN);
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
