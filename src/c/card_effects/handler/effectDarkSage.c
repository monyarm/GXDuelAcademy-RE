#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectDarkSage(struct CardEffectArgs *args) {
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            AskYesOrNoQuestion(str_will_you_add_a_spell_card_from_your_deck);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            if (!PromptState.answer) break;
            if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                       0))
                return 50;
            AskQuestion(str_select_card_in_the_list_to_add_to_your_h);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return EFFECT_HANDLER_STEP_125;
        case EFFECT_HANDLER_STEP_125:
            MoveCardToHand(args->player, DuelState.chosen[0].location, args->location);
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_10;
        case 50:
            QueueActionParams(ACTION_SHOW_MESSAGE, (u16)(u32)str_there_are_no_cards_in_your_deck_that_you,
                              (u32)str_there_are_no_cards_in_your_deck_that_you >> 16);
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_10;
    }
    return 0;
}
