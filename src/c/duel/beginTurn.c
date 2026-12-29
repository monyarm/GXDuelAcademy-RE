#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"

void QueueAction(enum Action action);
void AskQuestion(const char *text);

u16 BeginTurn(void) {
    u32 player = DUEL_FIELD->select.turn_player;

    switch (DUEL_FIELD->select.phase_state) {
        case 100:
            DuelProgress.phase_step = DUEL_STEP_END_PHASE;
            return 1;
        case 0:
            DUEL_FIELD->select.turn_player = 0;
            DUEL_FIELD->select.phase_state++;
            break;
        case 1:
            QueueAction(PLAYER_ACTION(player, ACTION_BEGIN_TURN));
            DUEL_FIELD->select.phase_state++;
            return 0;
        default:
            if (!Duelist[player].skip_turn) return 1;
            Duelist[player].skip_turn = 0;
            AskQuestion(str_skip_this_turn);
            DUEL_FIELD->select.phase_state = 100;
            return 0;
    }
    return 0;
}
