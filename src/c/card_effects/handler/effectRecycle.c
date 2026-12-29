#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectRecycle(struct CardEffectArgs *args)
{
    char text[256];
    if (!args->negated) {
        if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) {
            switch (EffectContext.handler_step) {
                case EFFECT_HANDLER_STEP_START:
                    if (CountEffectCandidates(args->player,
                                              card_number_to_id[LOCATION_CARD(args->location).card], 0)) {
                        PayLifePoints(args->player, 300);
                        return EFFECT_HANDLER_STEP_126;
                    }
                    break;
                case EFFECT_HANDLER_STEP_126:
                    ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_the_list_to_return, 1);
                    AskQuestion(text);
                    return EFFECT_HANDLER_STEP_125;
                case EFFECT_HANDLER_STEP_125:
                    FusionSummonDialogue(args->player, 18,
                                         card_number_to_id[LOCATION_CARD(args->location).card], 0);
                    return EFFECT_HANDLER_STEP_124;
                case EFFECT_HANDLER_STEP_124:
                    QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
                    return EFFECT_HANDLER_STEP_123;
                case EFFECT_HANDLER_STEP_123:
                    ReturnCardToDeck(args->player, DuelState.chosen[0].location, 0, args->location);
                    return EFFECT_HANDLER_STEP_10;
            }
        }
    }
    return 0;
}
