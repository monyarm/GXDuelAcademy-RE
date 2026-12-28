#include "global.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

u16 AdvanceCardEffectPipeline(void);
s32 RunAiTurn(void);

/* the end of a turn: the other duelist's turn starts once every effect has run */
s32 RunOpponentTurn(void) {
    DUEL_FIELD->select.turn_player = 1;
    if (SysState.duel_linked) {
        if (DuelEngine.duel_result_received) {
            DUEL_FIELD->select.phase_state = 10;
            DUEL_FIELD->select.phase_frames = 0;
            DuelProgress.phase_step++;
            return 0;
        }
        if (DuelEngine.end_duel_received) return 0;
        if (AdvanceCardEffectPipeline()) return 0;
        if (!DuelEngine.opponent_turn_finished) return 0;
        DuelEngine.opponent_turn_finished = 0;
    } else {
        if (!RunAiTurn()) return 0;
    }
    DuelProgress.phase_step -= DUEL_STEP_OPPONENT_TURN - DUEL_STEP_BEGIN_TURN;
    DUEL_FIELD->select.phase_state = 0;
    DUEL_FIELD->select.phase_frames = 0;
    if (SysState.duel_linked) DUEL_FIELD->select.turn++;
    return 0;
}
