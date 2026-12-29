#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "strings/system_string.h"

/* Green adds Red, Red adds Yellow, Yellow adds Green */
enum EffectHandlerStep EffectGadgetSearch(struct CardEffectArgs *args)
{
    char text[256];
    enum CardId wanted = 0;
    s32 i;
    if (args->negated) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_GREEN_GADGET:
            wanted = CARD_RED_GADGET;
            break;
        case CARD_RED_GADGET:
            wanted = CARD_YELLOW_GADGET;
            break;
        case CARD_YELLOW_GADGET:
            wanted = CARD_GREEN_GADGET;
            break;
    }
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      wanted) != 0) {
                if (args->player) {
                    PromptState.answer = 1;
                    return EFFECT_HANDLER_STEP_127;
                } else {
                    ReplaceStringInTemplate2(text, str_will_you_add_5_s_7_to_your_hand_from_the,
                                             GetCardNameFromOrdId((u16)CardIdToNumber(wanted)));
                    AskYesOrNoQuestion(text);
                }
                return EFFECT_HANDLER_STEP_127;
            }
            AskQuestion(str_there_are_no_cards_in_your_deck_that_you);
            return EFFECT_HANDLER_STEP_10;
        case EFFECT_HANDLER_STEP_127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_10;
            for (i = 0; i < Duelist[args->player].deck_count; i++) {
                u8 location = Duelist[args->player].deck[i];
                if (card_number_to_id[LOCATION_U8_CARD(location).card] == wanted) {
                    MoveCardToHand(args->player, location, args->location);
                    return EFFECT_HANDLER_STEP_10;
                }
            }
            return EFFECT_HANDLER_STEP_10;
        case EFFECT_HANDLER_STEP_10:
            QueueAction(args->player ? ACTION_SHUFFLE_DECK | ACTION_PLAYER_1 : ACTION_SHUFFLE_DECK);
            return 0;
    }
}
