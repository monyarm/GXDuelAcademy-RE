#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/text.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
u32 GetCardListLocation(u32 i);
s32 GetCardListCount(void);

/* removes monsters in the opponent's Graveyard from play: up to 2 for Kycoo, up to 3 for Dark Blade the Dragon
   Knight */
enum EffectHandlerStep EffectBanishOnBattleDamage(struct CardEffectArgs *args)
{
    char text[256];
    s32 i;
    s32 count;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_KYCOO_THE_GHOST_DESTROYER:
            count = 2;
            break;
        case CARD_DARK_BLADE_THE_DRAGON_KNIGHT:
            count = 3;
            break;
    }
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) <= 0)
                return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                CleanupCardActions();
                for (i = 0; i < count && i < GetCardListCount(); i++)
                    SendCardToGraveyard(GetCardListLocation(i), CARD_DESTINATION_REMOVED, LOCATION_NONE);
                ProcessCardActions();
                return EFFECT_HANDLER_STEP_DONE;
            }
            AskYesOrNoQuestion(str_will_you_remove_a_monster_from_your_oppo);
            return 127;
        case 127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            ReplaceNumberInTemplate(text, str_select_up_to_6_d_7_cards_in_the_list_to, count);
            AskQuestion(text);
            return 126;
        case 126:
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            OpenEffectCardList(count, LIST_CHOOSE_ANY);
            return 125;
        case 125:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++)
                SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_REMOVED, LOCATION_NONE);
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
