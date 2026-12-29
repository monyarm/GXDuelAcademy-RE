#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut5202(struct CardEffectArgs *args)
{
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (CountEffectCandidates(args->player, CARD_ORD_5202, 0)) {
                AskQuestion(str_select_spell_card_to_return_to_the_deck);
                return EFFECT_HANDLER_STEP_127;
            }
            break;
        case EFFECT_HANDLER_STEP_127:
            FusionSummonDialogue(args->player, 18, CARD_ORD_5202, 0);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            return EFFECT_HANDLER_STEP_120;
    }
    return 0;
}
