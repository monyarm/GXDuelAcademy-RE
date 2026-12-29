#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectLightOfJudgment(struct CardEffectArgs *args)
{
    char text[256];
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!CountEffectCandidates(args->player,
                                           card_number_to_id[LOCATION_CARD(args->location).card],
                                           args->targets[0])) {
                    AskQuestion(str_there_is_no_card_that_can_be_the_target);
                    return EFFECT_HANDLER_STEP_10;
                }
                ReplaceNumberInTemplate(text, str_select_6_d_7_of_your_opponents_cards_in, 1);
                AskQuestion(text);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     0);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                MoveCardToGraveyard(args->player, DuelState.chosen[0].location, args->location);
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
