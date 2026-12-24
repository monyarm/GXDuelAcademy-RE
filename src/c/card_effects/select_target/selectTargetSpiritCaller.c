#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 SelectTargetSpiritCaller(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                       0))
                return 1;
            if (args->player) {
                args->target_count = 0;
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) {
                    QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
                    AddEffectTarget(args, DuelState.chosen[0].location);
                }
                return 1;
            }
            AskYesOrNoQuestion(str_will_you_special_summon_a_monster_to_the);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (!PromptState.answer) return 1;
            AskQuestion(str_select_monster_in_the_list_to_special_su);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DuelState.chosen[0].location);
    return 1;
}
