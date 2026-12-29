#include "global.h"
#include "audio_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void AskQuestion(const char *question);
s32 PickFieldLocation(enum PickMask mask);
void CleanupCardActions(void);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 source);
void ProcessCardActions(void);
void PlaySfx(enum Sound sound);

/* two of the opponent's monsters are chosen and offered (Lava Golem); returns 1 at the end */
s32 TributeTwoOpponentMonsters(s32 player) {
    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            if (player) DUEL_FIELD->select.command_running = 0;
            AskQuestion(str_select_opponents_monster_to_offer);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        case 1:
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;

                DUEL_FIELD->select.summon_cost_cards = location | 0xFF00;
                QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);
                DUEL_FIELD->select.summon_cost_step++;
            }
            return 0;
        case 2:
            AskQuestion(str_select_another_opponents_monster_to_off);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        case 3:
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (location != (u8)DUEL_FIELD->select.summon_cost_cards) {
                    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);
                    CleanupCardActions();
                    SendCardToGraveyard((u8)DUEL_FIELD->select.summon_cost_cards,
                                        CARD_MOVE_BY(player & 1) | CARD_MOVE_TRIBUTED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        DuelState.command_location);
                    SendCardToGraveyard(
                        location, CARD_MOVE_BY(player & 1) | CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD,
                        DuelState.command_location);
                    ProcessCardActions();
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
