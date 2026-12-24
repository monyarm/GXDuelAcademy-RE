#include "global.h"
#include "game/duel.h"
#include "structs/CardEffect.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s16 FindCardEffect(u16 card);

/* runs the pending effect's handler until it ends; 1 when it is done or the card has none */
s32 InvokeCardEffectHandler(void) {
    switch (DuelEngine.handler_step) {
        case 0:
            EffectContext.effect_index = FindCardEffect(LOCATION_CARD(DuelEngine.effect.location).card);
            if (EffectContext.effect_index < 0) return 1;
            EffectContext.handler = card_effect_table[EffectContext.effect_index].handler;
            if (EffectContext.handler == NULL) return 1;
            EffectContext.handler_step = EFFECT_HANDLER_STEP_START;
            EffectContext.handler_counter = 0;
            DuelEngine.handler_step++;
        case 1:
            if (DuelEngine.has_effect_target)
                EffectContext.handler_step =
                    EffectContext.handler(&DuelEngine.effect, &DuelEngine.effect_target);
            else EffectContext.handler_step = EffectContext.handler(&DuelEngine.effect, NULL);
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_DONE) DuelEngine.handler_step++;
            break;
        default:
            return 1;
    }
    return 0;
}
