#include "global.h"
#include "game/duel.h"
#include "structs/CardEffect.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s16 FindCardEffect(u16 card);

/* runs the cost hook of the pending effect's card; 1 when it is done or the card has none */
s32 InvokeCardEffectCost(void) {
    switch (DuelEngine.cost_step) {
        case 0:
            EffectContext.effect_index = FindCardEffect(LOCATION_CARD(DuelEngine.effect.location).card);
            if (EffectContext.effect_index < 0) return 1;
            EffectContext.cost_hook = card_effect_table[EffectContext.effect_index].cost;
            if (EffectContext.cost_hook == NULL) return 1;
            EffectContext.cost_step = 0;
            DuelEngine.cost_step++;
            break;
        case 1:
            if (DuelEngine.has_effect_target) {
                if (EffectContext.cost_hook(&DuelEngine.effect, &DuelEngine.effect_target))
                    DuelEngine.cost_step++;
            } else {
                if (EffectContext.cost_hook(&DuelEngine.effect, NULL)) DuelEngine.cost_step++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}
