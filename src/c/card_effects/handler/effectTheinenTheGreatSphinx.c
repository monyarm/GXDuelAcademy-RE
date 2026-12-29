#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/text.h"

s32 CountEmptyFieldSlots(u32 player);
s32 ConditionTheinenTheGreatSphinx(struct CardEffectArgs *args, u32 target);
void PayLifePoints(u32 player, u32 amount);

/* for 500 Life Points it can be Special Summoned; for 500 more its ATK rises until the end of the turn */
enum EffectHandlerStep EffectTheinenTheGreatSphinx(struct CardEffectArgs *args, u32 target)
{
    char summon_question[256];
    char summon_template[256];
    char attack_question[256];
    char attack_template[256];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (args->event) {
        case 12:
            switch (EffectContext.handler_step) {
                case 128:
                    if (CountEmptyFieldSlots(args->player) == 0) return EFFECT_HANDLER_STEP_DONE;
                    if (!ConditionTheinenTheGreatSphinx(args, target)) return EFFECT_HANDLER_STEP_DONE;
                    ReplaceNumberInTemplate(summon_template, str_will_you_pay_6_d_7_lp_to_special_summon,
                                            500);
                    ReplaceStringInTemplate2(summon_question, summon_template,
                                             GetCardNameFromOrdId(LOCATION_CARD(args->location).card));
                    if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                    AskYesOrNoQuestion(summon_question);
                    return 127;
                case 127:
                    if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
                    PayLifePoints(args->player, 500);
                    return 126;
                case 126:
                    AskQuestion(str_select_monster_in_the_list_to_special_su_3);
                    return 125;
                case 125:
                    FusionSummonDialogue(args->player, 18,
                                         card_number_to_id[LOCATION_CARD(args->location).card], 0);
                    return 124;
                case 124:
                    RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 1);
                    return EFFECT_HANDLER_STEP_DONE;
            }
            return EFFECT_HANDLER_STEP_DONE;
        case 8:
            switch (EffectContext.handler_step) {
                case 128:
                    if (!ConditionTheinenTheGreatSphinx(args, target)) return EFFECT_HANDLER_STEP_DONE;
                    ReplaceNumberInTemplate(attack_template, str_will_you_pay_6_d_7_lp_to_increase_the_at,
                                            500);
                    ReplaceStringInTemplate2(attack_question, attack_template,
                                             GetCardNameFromOrdId(LOCATION_CARD(args->location).card));
                    if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                    AskYesOrNoQuestion(attack_question);
                    return 127;
                case 127:
                    if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
                    PayLifePoints(args->player, 500);
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
                    return 126;
            }
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
