#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

u16 ConditionARivalAppears(struct CardEffectArgs *args, u32 target);
u16 CanTargetARivalAppears(struct CardEffectArgs *args, u32 target);
enum EffectHandlerStep EffectARivalAppears(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionARivalAppears(args, target)) {
                    AskQuestion(str_the_application_requirements_for_the_eff);
                    return EFFECT_HANDLER_STEP_10;
                }
                if (!CanTargetARivalAppears(args, args->targets[0])) {
                    AskQuestion(str_there_is_no_card_that_can_be_the_target);
                    return EFFECT_HANDLER_STEP_10;
                }
                AskQuestion(str_select_monster_in_the_list_to_special_su_3);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     args->targets[0]);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
