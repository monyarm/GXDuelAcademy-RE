#ifndef AI_STATE_H
#define AI_STATE_H

#include "structs/TargetSelect.h"

#include "game/steps.h"

/* where the AI is in its turn (ai_phase_steps) */
struct AiState
{
    enum Phase phase;
    u8 step;            /* of the phase; the fields after it start at 0 in each step */
    u8 action_state;    /* where the current AI action is: which action of the step, 100 when done */
    u8 action_substep;  /* where that action is inside itself */
    u8 action_location; /* the card location the action chose */
    u8 effect_location; /* of a monster; only read by an action state nothing sets */
    u8 unused_6;
    u8 unused_7[3];
    u8 unused_A;
    u8 unused_B;
};
extern struct AiState AiState;

#endif
