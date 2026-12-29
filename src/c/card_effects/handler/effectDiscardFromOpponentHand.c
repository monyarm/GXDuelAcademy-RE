#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

void MoveCardToGraveyard(u32 player, u32 location, u32 source);
void ReturnCardToDeck(u32 player, u32 location, u32 to_top, u32 source);

/* Confiscation and Spiritual Water Art - Aoi discard a card from the opponent's hand, The Forceful Sentry returns
   one to the Deck */
enum EffectHandlerStep EffectDiscardFromOpponentHand(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0)
                return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 126;
                return EFFECT_HANDLER_STEP_DONE;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_CONFISCATION:
                case CARD_SPIRITUAL_WATER_ART_AOI:
                    AskQuestion(str_select_card_in_the_list_to_discard_from);
                    return 127;
                case CARD_THE_FORCEFUL_SENTRY:
                    AskQuestion(str_select_card_in_the_list_to_return_from_y);
                    return 127;
            }
            return EFFECT_HANDLER_STEP_DONE;
        case 127:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            return 125;
        case 125:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_CONFISCATION:
                case CARD_SPIRITUAL_WATER_ART_AOI:
                    MoveCardToGraveyard(args->player, DuelState.chosen[0].location, args->location);
                    break;
                case CARD_THE_FORCEFUL_SENTRY:
                    ReturnCardToDeck(args->player, DuelState.chosen[0].location, 1, args->location);
                    QueueAction(PLAYER_ACTION(OPPONENT(args->player), ACTION_SHUFFLE_DECK));
                    break;
            }
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
