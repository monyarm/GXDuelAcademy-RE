#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 SelectTargetPetenTheDarkClown(struct CardEffectArgs *args, u32 target) {
    char text[256];
    char text2[256];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!ConditionPetenTheDarkClown(args, target)) return 1;
            if (args->player) {
                PromptState.answer = 1;
            } else {
                ReplaceStringInTemplate2(text2, str_will_you_special_summon_5_s_7_from_the_d,
                                         GetCardNameFromOrdId(LOCATION_CARD(args->location).card));
                ReplaceStringInTemplate2(text, text2,
                                         GetCardNameFromOrdId(LOCATION_CARD(args->location).card));
                AskYesOrNoQuestion(text);
            }
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (!PromptState.answer) return 1;
            BanishCard(args->player, args->location, args->location);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            if (args->player) {
                QueueActionParam(2, DuelState.chosen[0].location);
                EffectContext.select_target_step = 4;
                return 0;
            }
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 args->location);
            EffectContext.select_target_step++;
            return 0;
        case 4:
            QueueActionParam(2, DuelState.chosen[0].location);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DuelState.chosen[0].location);
    return 1;
}
