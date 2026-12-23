#include "global.h"
#include "structs/MapMenu.h"
#include "structs/AiState.h"

extern const StepFunc ai_plan_steps[] asm("ai_group_handler_ptrs+12");

/* one frame of the AI's plan; 1 once it has no step left */
s32 AiRunStep(void) {
    StepFunc step = ai_plan_steps[AiState.step];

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
    return 1;
}
