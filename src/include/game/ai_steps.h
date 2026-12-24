#ifndef GAME_AI_STEPS_H
#define GAME_AI_STEPS_H

#include "game/steps.h"
#include "structs/AiState.h"

/* runs the current step of a NULL-terminated list; the function returns 1 when all are done.
   WHEN_DONE: a last statement before that */
#define DEFINE_RUN_AI_STEPS(name, steps, WHEN_DONE) \
    extern const StepFunc steps[];                  \
                                                    \
    s32 name(void) {                                \
        StepFunc step = steps[AiState.step];        \
                                                    \
        if (step) {                                 \
            if (step()) {                           \
                AiState.unk_2 = 0;                  \
                AiState.unk_3 = 0;                  \
                AiState.unk_4 = 0;                  \
                AiState.unk_5 = 0;                  \
                AiState.unk_A = 0;                  \
                AiState.unk_6 = 0;                  \
                AiState.step++;                     \
            }                                       \
            return 0;                               \
        }                                           \
        WHEN_DONE;                                  \
        return 1;                                   \
    }

#endif
