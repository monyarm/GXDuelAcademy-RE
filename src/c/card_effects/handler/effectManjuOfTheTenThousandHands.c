#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

/* adds a Ritual Monster or a Ritual Spell from the Deck to the hand */
enum EffectHandlerStep EffectManjuOfTheTenThousandHands(struct CardEffectArgs *args)
{
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0) {
                if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                AskQuestion(str_there_are_no_cards_in_your_deck_that_you);
                return EFFECT_HANDLER_STEP_100;
            }
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 126;
                return EFFECT_HANDLER_STEP_DONE;
            }
            AskYesOrNoQuestion(str_will_you_add_1_ritual_monster_card_or_ri);
            return 127;
        case 127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_100;
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            return 125;
        case 125:
            MoveCardToHand(args->player, DuelState.chosen[0].location, args->location);
            return EFFECT_HANDLER_STEP_100;
        default:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
