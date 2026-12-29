#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);

/* Special Summons a monster from the Deck when the card is destroyed */
enum EffectHandlerStep EffectRecruitOnDestroy(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!ConditionCanActivate(args, target)) break;
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0) {
                if (args->player == 1) break;
                AskQuestion(str_there_is_no_card_you_can_special_summon);
                return EFFECT_HANDLER_STEP_100;
            }
            if (args->player == 1) {
                if (!PickListCardForAi(LOCATION_CARD(args->location).card, 0)) break;
                return EFFECT_HANDLER_STEP_125;
            }
            AskYesOrNoQuestion(str_will_you_special_summon_a_monster_to_the);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            if (PromptState.answer == 0) break;
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return EFFECT_HANDLER_STEP_125;
        case EFFECT_HANDLER_STEP_125:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_PINCH_HOPPER:
                case CARD_PYRAMID_TURTLE:
                case CARD_THE_THING_IN_THE_CRATER:
                case CARD_HOWLING_INSECT:
                case CARD_MASKED_DRAGON:
                case CARD_HYENA:
                    RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
                    break;
                default:
                    RecordSpecialSummon(args->player, DuelState.chosen[0].location, 0, 1, 0);
                    break;
            }
            return EFFECT_HANDLER_STEP_124;
        case EFFECT_HANDLER_STEP_124:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_PINCH_HOPPER:
                case CARD_THE_THING_IN_THE_CRATER:
                    return EFFECT_HANDLER_STEP_DONE;
            }
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
