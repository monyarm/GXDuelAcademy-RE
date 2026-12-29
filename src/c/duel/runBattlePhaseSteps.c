#include "global.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

void QueueAction(enum Action action);

typedef u16 (*BattlePhaseStep)(u32 player);

extern const BattlePhaseStep battle_phase_steps[];

s32 RunBattlePhaseSteps(u32 player) {
    if (battle_phase_steps[DUEL_FIELD->select.phase_step] != NULL) {
        if (battle_phase_steps[DUEL_FIELD->select.phase_step](player)) {
            DUEL_FIELD->select.phase_substep = 0;
            DUEL_FIELD->select.phase_step++;
            if (BattleState.ended && DUEL_FIELD->select.phase_step <= (u32)BATTLE_PHASE_ATTACK_AGAIN)
                DUEL_FIELD->select.phase_step = BATTLE_PHASE_END_EVENT;
        }
        return 0;
    }
    QueueAction(PLAYER_ACTION(DUEL_FIELD->select.turn_player, ACTION_ENTER_MAIN_PHASE_2));
    return 1;
}
