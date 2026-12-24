#ifndef ENDING_SCREEN_H
#define ENDING_SCREEN_H

#include "structs/ObjAnime.h"

struct EndingScreen
{
    u8 step;
    u8 part_step; /* of the credits, the congratulations and the card */
    u8 unk_2;
    u8 substep;
    u8 unk_4;
    u8 unk_5;
    u16 unk_6;
    u16 frame; /* of the turning card (DrawEndingTurningCard) */
    u8 unk_A;
    u8 unk_B;
    u8 unk_C[2];
    u16 unk_E;
    u8 unk_10;
    u8 order[70];
    u8 unk_57;
    struct ObjAnime objects[2]; /* the Winged Kuribohs of the card */
};

extern struct EndingScreen EndingScreen;

/* runs one part of the ending, which starts over after its last step; a last argument is
   what else to clear when a step is done */
#define DEFINE_RUN_ENDING_PART(name, steps, ...)       \
    extern const StepFunc steps[];                     \
                                                       \
    s32 name(void) {                                   \
        StepFunc step = steps[EndingScreen.part_step]; \
                                                       \
        if (step != NULL) {                            \
            if (step()) {                              \
                EndingScreen.part_step++;              \
                EndingScreen.substep = 0;              \
                EndingScreen.unk_4 = 0;                \
                __VA_ARGS__;                           \
            }                                          \
            return 0;                                  \
        }                                              \
        EndingScreen.part_step = 0;                    \
        EndingScreen.substep = 0;                      \
        EndingScreen.unk_4 = 0;                        \
        return 1;                                      \
    }

#endif
