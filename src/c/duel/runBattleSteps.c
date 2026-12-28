#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/BattleState.h"
#include "structs/EffectContext.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"
#include "game/duel.h"
#include "game/steps.h"

extern const StepFunc battle_steps[];
s32 HandleWinCondition(void);

/* 1 once the attack is over */
s32 RunBattleSteps(void *work) {
    if (battle_steps[BattleState.step] != NULL) {
        if (((s16 (*)(void *))battle_steps[BattleState.step])(work)) {
            BattleState.step++;
            BattleState.substep = 0;
            BattleState.unused_C[0] = 0;
            BattleState.unused_C[1] = 0;
            if (HandleWinCondition()) {
                END_DUEL();
                return 1;
            }
            if (battle_steps[BattleState.step] == NULL) return 1;
        }
        return 0;
    }
    return 1;
}
