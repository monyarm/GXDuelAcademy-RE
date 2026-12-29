#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectThestalosTheFirestormMonarch(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (Duelist[OPPONENT(args->player)].hand_count) {
                    RequestRandomDiscard(OPPONENT(args->player), 1, 1);
                    return EFFECT_HANDLER_STEP_120;
                }
                break;
            case EFFECT_HANDLER_STEP_120:
                if ((u32)LOCATION_CARD(DUEL_FIELD->select.answers[0]).race <= TYPE_REPTILE)
                    InflictDamage(OPPONENT(args->player),
                                  LOCATION_CARD(DUEL_FIELD->select.answers[0]).level * 100);
                break;
        }
    }
    return 0;
}
