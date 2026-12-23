#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

#ifdef REGION_JP
#define GAIN_LP_TEXT 0xB08
#define DAMAGE_TEXT  0x9B8
#else
#define GAIN_LP_TEXT 0xB42
#define DAMAGE_TEXT  0x9C6
#endif

s32 SelectTargetPoisonOfTheOldMan(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskMultiple(str_select_effect_to_activate, str_select_effect_to_activate + GAIN_LP_TEXT,
                        str_select_effect_to_activate + DAMAGE_TEXT, 0);
            EffectContext.select_target_step++;
            return 0;
        default:
            AddEffectTarget(args, PromptState.answer);
            return 1;
    }
}
