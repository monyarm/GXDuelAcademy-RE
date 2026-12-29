#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectTrapToDeckTop(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (args->player) return 0;
                if (!ConditionDeckHasMatch(args, target)) return 0;
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_ASWAN_APPARITION:
                        AskYesOrNoQuestion(str_will_you_place_a_trap_card_in_your_grave);
                        break;
                    case CARD_NUBIAN_GUARD:
                        AskYesOrNoQuestion(str_will_you_place_a_continuous_spell_card_i);
                        break;
                    default:
                        return 0;
                }
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (!PromptState.answer) return 0;
                ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_the_list_to_return, 1);
                AskQuestion(text);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     0);
                return EFFECT_HANDLER_STEP_125;
            default:
                ReturnCardToDeck(args->player, DuelState.chosen[0].location, 1, args->location);
                break;
        }
    }
    return 0;
}
