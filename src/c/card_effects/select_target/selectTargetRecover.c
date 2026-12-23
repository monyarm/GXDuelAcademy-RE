#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

#ifdef REGION_JP
#define WROUGHTWEILER_TEXT 0x2A90
#define OTHER_TEXT         0x2AB4
#else
#define WROUGHTWEILER_TEXT 0x2902
#define OTHER_TEXT         0x292A
#endif
s32 SelectTargetRecover(struct CardEffectArgs *args, u32 target) {
    char text[256];
    char text2[256];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!ConditionFusionRecovery(args, target)) return 1;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_WROUGHTWEILER:
                    ReplaceStringInTemplate2(text, str_select_1_5_s_7_in_the_list_to_add_to_you,
                                             str_select_1_5_s_7_in_the_list_to_add_to_you +
                                                 WROUGHTWEILER_TEXT);
                    break;
                case CARD_FUSION_RECOVERY:
                    ReplaceStringInTemplate2(text, str_select_1_5_s_7_in_the_list_to_add_to_you,
                                             str_select_1_5_s_7_in_the_list_to_add_to_you + OTHER_TEXT);
                    break;
                default:
                    return 1;
            }
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 1);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            QueueActionParam(2, DuelState.chosen[0].location);
            AddEffectTarget(args, DuelState.chosen[0].location);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            ReplaceStringInTemplate2(text2, str_select_1_5_s_7_in_the_list_to_add_to_you,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_POLYMERIZATION)));
            AskQuestion(text2);
            EffectContext.select_target_step++;
            return 0;
        case 4:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 2);
            EffectContext.select_target_step++;
            return 0;
    }
    QueueActionParam(2, DuelState.chosen[0].location);
    AddEffectTarget(args, DuelState.chosen[0].location);
    return 1;
}
