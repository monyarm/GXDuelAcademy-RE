#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

/* Special Summons a monster its own rule allows from the Deck (or elsewhere) and shows it */
enum EffectHandlerStep EffectSpellCounterTribute(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0) {
                if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                AskQuestion(str_there_is_no_card_you_can_special_summon);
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
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            return 125;
        case 125:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            if (LOCATION_SLOT(LOCATION_CARD(DuelState.chosen[0].location).zone) == ZONE_DECK)
                QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
