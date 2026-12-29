#include "global.h"
#include "game/duel.h"
#include "game/card.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/DuelState.h"
void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectNinjitsuArtOfTransformation(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionOnSummon(args, target)) break;
                if (!CountEffectCandidates(args->player,
                                           card_number_to_id[LOCATION_CARD(args->location).card],
                                           args->targets[0])) {
                    AskQuestion(str_there_is_no_card_you_can_special_summon);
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
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_125:
                QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD), args->location,
                                   DuelState.chosen[0].location, CARD_LINK_WHILE_ON_FIELD);
                return EFFECT_HANDLER_STEP_10;
            case EFFECT_HANDLER_STEP_10:
                QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
                break;
        }
    }
    return 0;
}
