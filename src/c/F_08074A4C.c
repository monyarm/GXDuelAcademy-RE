#include "global.h"
#include "structs/AiState.h"

extern const StepFunc ai_group_handler_ptrs[];
u16 HasMonsterThatCanAttack(s32 player);

/* one frame of the plan; 1 once it has no step left, and then the plan after the next one if player 1 has no
   monster to attack with */
s32 F_08074A4C(void) {
    StepFunc step = ai_group_handler_ptrs[AiState.step];

    if (step) {
        if (step()) {
            AiState.unk_2 = 0;
            AiState.unk_3 = 0;
            AiState.unk_4 = 0;
            AiState.unk_5 = 0;
            AiState.unk_A = 0;
            AiState.unk_6 = 0;
            AiState.step++;
        }
        return 0;
    }
    if (!HasMonsterThatCanAttack(1)) AiState.plan += 2;
    return 1;
}
