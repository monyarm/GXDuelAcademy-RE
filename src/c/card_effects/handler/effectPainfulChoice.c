#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectPainfulChoice(struct CardEffectArgs *args, u32 target)
{
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionPainfulChoice(args, target)) return 0;
                AskQuestion(str_select_5_cards_in_the_deck);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                StartEffectCardList(EFFECT_LIST_DECK, 0);
                InitCardListScreen(0, 5, DuelState.chosen, LIST_CHOOSE);
                DuelState.list_step = 0;
                DuelState.overlay = OVERLAY_CARD_LIST;
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                for (i = 0; i <= 4; i++) EffectContext.handler_cards[i] = DuelState.chosen[i].location;
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_125:
                ApplyTargetSelectRequest(OPPONENT(args->player), REQUEST_PAINFUL_CHOICE,
                                         EffectContext.handler_cards, 3);
                return EFFECT_HANDLER_STEP_124;
            case EFFECT_HANDLER_STEP_124:
                CleanupCardActions();
                for (i = 0; i <= 4; i++) {
                    if (EffectContext.handler_cards[i] == TargetSelect.answers[0])
                        SendCardToGraveyard(EffectContext.handler_cards[i], CARD_DESTINATION_HAND,
                                            args->location);
                    else
                        SendCardToGraveyard(EffectContext.handler_cards[i], CARD_DESTINATION_GRAVEYARD,
                                            args->location);
                }
                ProcessCardActions();
                return EFFECT_HANDLER_STEP_100;
            default:
                QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
                break;
        }
    }
    return 0;
}
