#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 SelectTargetPoisonOfTheOldMan(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskMultiple(str_select_effect_to_activate, str_you_regain_1200_lp,
                        str_deal_800_points_of_damage_to_your_oppone, 0);
            EffectContext.select_target_step++;
            return 0;
        default:
            AddEffectTarget(args, PromptState.answer);
            return 1;
    }
}
