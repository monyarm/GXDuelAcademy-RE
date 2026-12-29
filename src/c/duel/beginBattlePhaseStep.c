#include "global.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "strings/system_string.h"

void AskQuestion(const char *text);

/* the first step of the Battle Phase: skips the phase if an effect makes the player (the AI gives the reason) */
s32 BeginBattlePhaseStep(u32 player) {
    switch (DUEL_FIELD->select.phase_substep) {
        case 100:
            AskQuestion(str_skip_the_battle_phase);
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 101:
            DUEL_FIELD->select.phase_step = BATTLE_PHASE_END_EVENT;
            break;
        case 0:
            if (Duelist[player].skip_battle) {
                QueueActionParam(PLAYER_ACTION(player, ACTION_SKIP_BATTLE), 0);
                DUEL_FIELD->select.phase_substep = 100;
                return 0;
            }
            QueueActionParams(PLAYER_ACTION(player, ACTION_ALLOW_ATTACKS), 1, 0);
            BattleState.attacker = LOCATION_NONE;
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 1:
            QueueAction(PLAYER_ACTION(DUEL_FIELD->select.turn_player, ACTION_ENTER_BATTLE_PHASE));
            DUEL_FIELD->select.phase_substep++;
            return 0;
        default:
            BattleState.unused_0_5 = 0;
            BattleState.ended = 0;
            break;
    }
    return 1;
}
