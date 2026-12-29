#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/text.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void QueueUseOncePerTurnEffect(u32 location);

/* removes up to 3 monsters in the Graveyard from play; a link to itself counts each */
enum EffectHandlerStep EffectBazooTheSoulEater(struct CardEffectArgs *args)
{
    char text[256];
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            QueueUseOncePerTurnEffect(args->location);
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) <= 0)
                return EFFECT_HANDLER_STEP_DONE;
            ReplaceNumberInTemplate(text, str_select_up_to_6_d_7_cards_in_the_list_to, 3);
            AskQuestion(text);
            return 127;
        case 127:
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            OpenEffectCardList(3, LIST_CHOOSE_SOME);
            return 126;
        case 126:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++) {
                SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_REMOVED, LOCATION_NONE);
                QueueLinkCardOrZone(args->player, args->location, args->location,
                                    CARD_LINK_UNTIL_NEXT_TURN_ENDS);
            }
            ProcessCardActions();
            return 125;
        default:
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT);
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
