#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

/* adds a card its own rule allows from the Deck (or elsewhere) to the hand and shows it */
s32 EffectSearchDeck(struct CardEffectArgs *args) {
    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0) {
                if (args->player == 1) return 0;
                AskQuestion(str_there_are_no_cards_in_your_deck_that_you);
                return 0;
            }
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 126;
                return 0;
            }
            AskQuestion(str_select_card_in_the_list_to_add_to_your_h);
            return 127;
        case 127:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            return 125;
        case 125:
            MoveCardToHand(args->player, DuelState.chosen[0].location, args->location);
            if (LOCATION_SLOT(LOCATION_CARD(DuelState.chosen[0].location).zone) == ZONE_DECK)
                QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            break;
    }
    return 0;
}
