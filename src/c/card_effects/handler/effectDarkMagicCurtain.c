#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

/* Special Summons Dark Magician from the Deck; the player may not summon anything else this turn */
enum EffectHandlerStep EffectDarkMagicCurtain(struct CardEffectArgs *args)
{
    if (args->negated) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_LIMIT_SUMMONS), 7, 0);
        return EFFECT_HANDLER_STEP_DONE;
    }
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0) {
                if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                AskQuestion(str_there_are_no_cards_in_your_deck_that_you);
                return EFFECT_HANDLER_STEP_DONE;
            }
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 126;
                return EFFECT_HANDLER_STEP_DONE;
            }
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 127;
        case 127:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 4);
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return 120;
        default:
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_LIMIT_SUMMONS), 7, 0);
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
