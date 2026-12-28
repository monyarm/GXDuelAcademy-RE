#include "global.h"
#include "structs/AiState.h"

s32 RunAiSpellActivation(s32);

/* Main Phase 2 step: activates the AI's priority B spells (RunAiSpellActivation(1)) until the action state advances */
s32 RunAiMainPhase2Spells(void) {
    u32 done = AiState.action_state;

    if (done == 0) {
        if ((u16)RunAiSpellActivation(1)) {
            AiState.action_state = done;
            AiState.action_substep = done;
        }
        return 0;
    }
    return 1;
}
