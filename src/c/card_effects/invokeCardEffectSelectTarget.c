#include "global.h"
#include "game/duel.h"
#include "structs/CardEffect.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s16 FindCardEffect(u16 card);

/* runs the hook that picks the targets of the pending effect's card; 1 when it is done or the card has none */
s32 InvokeCardEffectSelectTarget(void) {
    switch (DuelEngine.select_target_step) {
        case 0:
            EffectContext.effect_index = FindCardEffect(LOCATION_CARD(DuelEngine.effect.location).card);
            if (EffectContext.effect_index < 0) return 1;
            EffectContext.select_target_hook = card_effect_table[EffectContext.effect_index].select_target;
            if (EffectContext.select_target_hook == NULL) return 1;
            EffectContext.select_target_step = 0;
            DuelEngine.select_target_step++;
            break;
        case 1:
            if (DuelEngine.has_effect_target) {
                if (EffectContext.select_target_hook(&DuelEngine.effect, &DuelEngine.effect_target))
                    DuelEngine.select_target_step++;
            } else {
                if (EffectContext.select_target_hook(&DuelEngine.effect, NULL))
                    DuelEngine.select_target_step++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}
