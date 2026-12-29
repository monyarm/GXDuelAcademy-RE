#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

u16 ConditionPotOfGenerosity(struct CardEffectArgs *args, u32 target);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 source);

s32 EffectPotOfGenerosity(struct CardEffectArgs *args, u32 target) {
    char text[256];
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!ConditionPotOfGenerosity(args, target)) return EFFECT_HANDLER_STEP_DONE;
            ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_your_hand_to_retur, 2);
            AskQuestion(text);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            StartEffectCardList(EFFECT_LIST_HAND, 0);
            OpenEffectCardList(2, 1);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++)
                SendCardToGraveyard(DuelState.chosen[i].location,
                                    CARD_MOVE_BY(args->player) | CARD_DESTINATION_DECK_TOP, args->location);
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_125;
        default:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_DONE;
    }
}
