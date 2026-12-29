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
#include "game/text.h"

/* adds a card its own rule allows from the Deck to the hand: Gazelle, a Ritual Monster, a Ritual Spell or Harpie
   Lady */
enum EffectHandlerStep EffectSearchOnSummon(struct CardEffectArgs *args)
{
    char text[128];

    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0)
                return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 125;
                return 123;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_BERFOMET:
                    ReplaceStringInTemplate2(
                        text, str_will_you_add_1_5_s_7_from_your_deck_to_y,
                        GetCardNameFromOrdId((u16)CardIdToNumber(CARD_GAZELLE_THE_KING_OF_MYTHICAL_BEASTS)));
                    AskYesOrNoQuestion(text);
                    break;
                case CARD_SENJU_OF_THE_THOUSAND_HANDS:
                    AskYesOrNoQuestion(str_will_you_add_a_ritual_monster_card_from);
                    break;
                case CARD_SONIC_BIRD:
                    AskYesOrNoQuestion(str_will_you_add_a_ritual_spell_card_from_yo);
                    break;
                case CARD_BIRDFACE:
                    ReplaceStringInTemplate2(text, str_will_you_add_1_5_s_7_from_your_deck_to_y,
                                             GetCardNameFromOrdId((u16)CardIdToNumber(CARD_HARPIE_LADY)));
                    AskYesOrNoQuestion(text);
                    break;
            }
            return 127;
        case 127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_select_card_in_the_list_to_add_to_your_h);
            return 126;
        case 126:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 125;
        case 125:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            return 124;
        case 124:
            MoveCardToHand(args->player, DuelState.chosen[0].location, args->location);
            return 123;
        case 123:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
