#include "global.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
s32 PickListCardForAi(u32 card, u32 list);
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);
void BanishCard(u32 player, u32 location, u32 source);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

enum EffectHandlerStep EffectBanishFromGraveyard(struct CardEffectArgs *args)
{
    char text[256];
    s32 most, i;

    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_SOUL_RELEASE:
            most = 5;
            break;
        case CARD_GRAVEDIGGER_GHOUL:
        case CARD_KYCOO_THE_GHOST_DESTROYER:
            most = 2;
            break;
        case CARD_DISAPPEAR:
            most = 1;
            break;
        default:
            return EFFECT_HANDLER_STEP_DONE;
    }
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) <= 0)
                return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) {
                    CleanupCardActions();
                    /* the original's mistake: always the first of the chosen cards */
                    for (i = 0; i < CardListParams.chosen_count; i++)
                        SendCardToGraveyard(DuelState.chosen[0].location, CARD_DESTINATION_REMOVED,
                                            LOCATION_NONE);
                    ProcessCardActions();
                    return EFFECT_HANDLER_STEP_DONE;
                }
                return EFFECT_HANDLER_STEP_DONE;
            }
            if (most > 1) {
                ReplaceNumberInTemplate(text, str_select_up_to_6_d_7_cards_in_the_list_to, most);
                AskQuestion(text);
            } else {
                AskQuestion(str_select_card_in_the_list_to_remove_from_t);
            }
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            if (most > 1) {
                CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
                OpenEffectCardList(most, LIST_CHOOSE_SOME);
                return EFFECT_HANDLER_STEP_125;
            }
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            BanishCard(args->player, DuelState.chosen[0].location, LOCATION_CARD(args->location).card);
            break;
        case EFFECT_HANDLER_STEP_125:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++)
                SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_REMOVED, LOCATION_NONE);
            ProcessCardActions();
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
