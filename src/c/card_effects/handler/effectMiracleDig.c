#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectMiracleDig(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionMiracleDig(args, target)) break;
                EffectContext.handler_counter = 3;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                if (CountEffectCandidates(args->player, CARD_MIRACLE_DIG, 0)) {
                    AskQuestion(str_select_removed_card_in_the_list_to_retur);
                    return EFFECT_HANDLER_STEP_126;
                }
                break;
            case EFFECT_HANDLER_STEP_126:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     0);
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_125:
                MoveCardToGraveyard(args->player, DuelState.chosen[0].location, args->location);
                if (--EffectContext.handler_counter) return EFFECT_HANDLER_STEP_127;
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
