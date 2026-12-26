#ifndef GAME_STEPS_H
#define GAME_STEPS_H

#include "global.h"

/* A screen is a list of functions run one after the other: each is called every frame until it
   returns non-zero.  SysState.step_0..step_4 count the steps of such lists nested in each other
   (going to the next step of one clears the counters below it), and some screens have their own
   counter. */
typedef u16 (*StepFunc)(void);

/* the screen that plays a duel of each type (the types of duel_id_pairs, tools/gxda/duels.py) */
struct DuelRunner
{
    u16 type;
    u16 linked; /* the opponent is on the other end of the link cable */
    StepFunc run;
};

#define RESET_STEPS_FROM_2() \
    SysState.step_2 = 0;     \
    SysState.step_3 = 0;     \
    SysState.step_4 = 0
#define RESET_STEPS_FROM_3() \
    SysState.step_3 = 0;     \
    SysState.step_4 = 0

/* runs the current step of a NULL-terminated list; the function returns 1 when all are done.
   A last argument is what to clear when a step is done */
#define DEFINE_RUN_STEPS(name, steps, counter, ...) \
    extern const StepFunc steps[];                  \
                                                    \
    s32 name(void) {                                \
        StepFunc step = steps[counter];             \
                                                    \
        if (step != NULL) {                         \
            if (step()) {                           \
                counter++;                          \
                __VA_ARGS__;                        \
            }                                       \
            return 0;                               \
        }                                           \
        return 1;                                   \
    }

/* the same, looking the step up again to call it */
#define DEFINE_RUN_STEPS_BY_INDEX(name, steps, counter, ...) \
    extern const StepFunc steps[];                           \
                                                             \
    s32 name(void) {                                         \
        if (steps[counter] != NULL) {                        \
            if (steps[counter]()) {                          \
                counter++;                                   \
                __VA_ARGS__;                                 \
            }                                                \
            return 0;                                        \
        }                                                    \
        return 1;                                            \
    }

/* a screen with one function that opens it and one that runs it, on SysState.step_1 */
#define DEFINE_OPEN_AND_RUN(name, open, run) \
    u16 run(void);                           \
                                             \
    s32 name(void) {                         \
        u32 step = SysState.step_1;          \
                                             \
        if (step == 0) {                     \
            open;                            \
            SysState.step_1++;               \
            return 0;                        \
        }                                    \
        return run();                        \
    }

#endif
