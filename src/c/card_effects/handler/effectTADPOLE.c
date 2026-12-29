#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/text.h"

/* adds another T.A.D.P.O.L.E. from the Deck to the hand */
enum EffectHandlerStep EffectTADPOLE(struct CardEffectArgs *args)
{
    char text[256];
    s32 i;
    u8 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0)) {
                ReplaceStringInTemplate2(text, str_will_you_add_5_s_7_to_your_hand_from_the,
                                         GetCardNameFromOrdId(LOCATION_CARD(args->location).card));
                AskYesOrNoQuestion(text);
                return 127;
            }
            AskQuestion(str_there_are_no_cards_in_your_deck_that_you);
            return 10;
        case 127:
            if (PromptState.answer != 0) {
                SWITCH_LOCATIONS_IN_PILE(i, location, args->player, deck) {
                    case CARD_T_A_D_P_O_L_E:
                        MoveCardToHand(args->player, location, args->location);
                        return 10;
                }
            }
            return 10;
        case 10:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_DONE;
    }
}
