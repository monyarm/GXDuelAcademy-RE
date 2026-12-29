#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGamble(struct CardEffectArgs *args)
{

    enum Action action;
    if (!args->negated) {
        if (EffectContext.handler_step != EFFECT_HANDLER_STEP_127) {
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
                SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            }
        } else {
            if (DUEL_FIELD->select.answers[0] != 0) {

                if (Duelist[args->player].hand_count <= 4u)
                    DrawCards(args->player, 5 - Duelist[args->player].hand_count);
            } else {
                if (args->player) {
                    action = ACTION_PLAYER_1 | ACTION_SKIP_TURN;
                } else {
                    action = ACTION_SKIP_TURN;
                }
                QueueActionParams(action, 1, 0);
            }
            return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
