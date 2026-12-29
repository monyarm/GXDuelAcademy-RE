#ifndef GAME_AI_STEPS_H
#define GAME_AI_STEPS_H

#include "game/steps.h"
#include "structs/AiState.h"

/* runs the current step of a NULL-terminated list; the function returns 1 when all are done.
   A last argument is a statement before that */
#define DEFINE_RUN_AI_STEPS(name, steps, ...) \
    extern const StepFunc steps[];            \
                                              \
    s32 name(void) {                          \
        StepFunc step = steps[AiState.step];  \
                                              \
        if (step) {                           \
            if (step()) {                     \
                AiState.action_state = 0;     \
                AiState.action_substep = 0;   \
                AiState.action_location = 0;  \
                AiState.effect_location = 0;  \
                AiState.unused_A = 0;         \
                AiState.unused_6 = 0;         \
                AiState.step++;               \
            }                                 \
            return 0;                         \
        }                                     \
        __VA_ARGS__;                          \
        return 1;                             \
    }

#endif
