#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"
#include "structs/DuelField.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"

s32 CanSummonMegarockDragon(u32 player);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
void SendCardToGraveyard(u32 location, enum CardDestination how, u32 cause);

/* the cost of Megarock Dragon; 1 once it is paid */
s32 BanishRocksToSummon(u32 player) {
    s32 i;

    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            if (!CanSummonMegarockDragon(player)) {
                DUEL_FIELD->select.command_running = 0;
                return 0;
            }
            DUEL_FIELD->select.summon_cost_paid = 0;
            DUEL_FIELD->select.summon_cost_step++;
        case 1:
            if (player == 0) AskQuestion(str_select_card_in_the_list_to_remove_from_t);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        case 2:
            if (player != 0) {
                DUEL_FIELD->select.command_running = 0;
                return 0;
            }
            InitCardListScreen(0, CountEffectCandidates(0, CARD_MEGAROCK_DRAGON, 0), DuelState.chosen,
                               LIST_CHOOSE_SOME);
            DuelState.list_step = 0;
            DuelState.overlay = OVERLAY_CARD_LIST;
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        default:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++)
                SendCardToGraveyard(DuelState.chosen[i].location, 2, DuelState.command_location);
            ProcessCardActions();
            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_EFFECT_VALUE), DuelState.command_location,
                              CardListParams.chosen_count);
            return 1;
    }
}
