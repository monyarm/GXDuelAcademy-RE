#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

enum EffectHandlerStep EffectDrawOnDestroy(struct CardEffectArgs *args)
{
    s32 count;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ELEMENTAL_HERO_BUBBLEMAN:
            count = 2;
            break;
        case CARD_POISON_DRAW_FROG:
            count = 1;
            break;
        default:
            return 0;
    }
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (args->player) {
                if (Duelist[1].deck_count >= count) PromptState.answer = 1;
                else PromptState.answer = 0;
            } else {
                AskYesOrNoQuestion(str_will_you_draw_a_card);
            }
            return EFFECT_HANDLER_STEP_127;
        default:
            if (PromptState.answer) DrawCards(args->player, count);
            break;
    }
    return 0;
}
