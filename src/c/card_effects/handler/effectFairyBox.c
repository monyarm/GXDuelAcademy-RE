#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectFairyBox(struct CardEffectArgs *args)
{
    u8 attacker = args->event_value;
    if (args->negated) return 0;
    if (attacker == LOCATION_NONE) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(attacker).zone) != ZONE_MONSTER) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(attacker).zone) == args->player) return 0;
    if (args->event == CARD_EFFECT_EVENT_ATTACK_DECLARED) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (DUEL_FIELD->select.answers[0])
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_ZERO_ATTACKER_ATK),
                                     args->event_value);
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
