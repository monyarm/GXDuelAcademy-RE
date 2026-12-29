#include "global.h"
#include "strings/duel_assertion_strings.h"
#include "structs/DuelField.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/player_request.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"

s32 PickListCardForAi(u32 card, u32 list);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);
void DebugPrintf(const char *format, ...);
void JustReturnsToo(void);

/* the player chooses the monster that the card lets them summon */
s32 AskForMonsterToSummon(u32 player, u16 card, u16 source) {
    switch (DUEL_FIELD->select.action_step) {
        case 0:
            if (player) {
                DebugPrintf(str_need_to_be_selected_by_cpu);
                JustReturnsToo();
                if (PickListCardForAi(card, 0)) DUEL_FIELD->select.answers[0] = DuelState.chosen[0].location;
                return 1;
            }
            switch (card_number_to_id[card]) {
                case CARD_ORD_4923:
                    AskQuestion(str_select_monster_in_the_list_to_play_from);
                    break;
                case CARD_THE_SHALLOW_GRAVE:
                    AskQuestion(str_select_monster_in_the_list_to_set_from_t);
                    break;
                case CARD_GILASAURUS:
                    AskQuestion(str_select_monster_in_the_list_to_special_su);
                    break;
                default:
                    return 1;
            }
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            FusionSummonDialogue(player, 18, card_number_to_id[card], source);
            DUEL_FIELD->select.action_step++;
            return 0;
    }
    DUEL_FIELD->select.answers[0] = DuelState.chosen[0].location;
    if (ASKED_BY_LINK) DUEL_FIELD->select.answers[0] = LOCATION_SWAP_PLAYER(DuelState.chosen[0].location);
    return 1;
}
