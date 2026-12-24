#include "global.h"
#include "structs/AiState.h"
#include "game/ai_steps.h"
#include "structs/DuelField.h"

extern const StepFunc ai_phase_steps[];

/* the AI's turn, a phase after the other; returns 1 when it is over */
s32 RunAiTurn(void) {
    StepFunc step = ai_phase_steps[AiState.phase];

    if (step) {
        if ((u16)step()) {
            DUEL_FIELD->select.phase_state = 0;
            DUEL_FIELD->select.phase_frames = 0;
            AiState.step = 0;
            AiState.phase++;
        }
        return 0;
    }
    return 1;
}
