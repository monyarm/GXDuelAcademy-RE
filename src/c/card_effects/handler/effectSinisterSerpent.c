#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

enum EffectHandlerStep EffectSinisterSerpent(struct CardEffectArgs *args)
{
    char text[128];
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_GRAVEYARD) {
                if (args->player) {
                    PromptState.answer = 1;
                    return EFFECT_HANDLER_STEP_126;
                }
                ReplaceStringInTemplate2(text, str_return_5_s_7_in_the_graveyard_to_the_han,
                                         GetCardNameFromOrdId((u16)CardIdToNumber(CARD_SINISTER_SERPENT)));
                AskYesOrNoQuestion(text);
                return EFFECT_HANDLER_STEP_127;
            }
            break;
        case EFFECT_HANDLER_STEP_127:
            if (!PromptState.answer) break;
            EffectContext.handler_step--;
        case EFFECT_HANDLER_STEP_126:
            MoveCardToHand(args->player, args->location, args->location);
            break;
    }
    return 0;
}
