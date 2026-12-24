#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/BattleState.h"
#include "structs/EffectContext.h"
#include "structs/DuelField.h"
#include "structs/Unk19EE0.h"
#include "game/steps.h"

extern const StepFunc battle_steps[];
s32 HandleWinCondition(void);

/* an attack: runs its steps; returns 1 once it is over */
s32 RunBattleSteps(void *work) {
    if (battle_steps[BattleState.step] != NULL) {
        if (((s16 (*)(void *))battle_steps[BattleState.step])(work)) {
            BattleState.step++;
            BattleState.substep = 0;
            BattleState.unk_C[0] = 0;
            BattleState.unk_C[1] = 0;
            if (HandleWinCondition()) {
                EffectContext.pending_count = 0;
                EffectContext.chain.unk_241 = 0;
                EffectContext.chain.length = 0;
                EffectContext.unk_7CC_1 = 0;
                EffectContext.unk_7BC_10 = 0;
                UnkRam_02019EE0.phase_step = 9;
                DUEL_FIELD->select.unk_24_15 = 0;
                DUEL_FIELD->select.unk_24_23 = 0;
                return 1;
            }
            if (battle_steps[BattleState.step] == NULL) return 1;
        }
        return 0;
    }
    return 1;
}
