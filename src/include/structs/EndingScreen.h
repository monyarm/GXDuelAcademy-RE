#ifndef ENDING_SCREEN_H
#define ENDING_SCREEN_H

#include "structs/ObjAnime.h"

struct EndingScreen
{
    u8 step;
    u8 part_step; /* of the credits, the congratulations and the card */
    u8 part;      /* RunEndingParts */
    u8 substep;
    u8 count; /* of the step: its frames, or the blocks of credits shown */
    u8 scrolling:1;
    u8 last_card:1; /* the turning card is the Winged Kuriboh next */
    u8 last_card_shown:1;
    u8 unused_5_3:5;
    u16 turn_timer;
    u16 frame; /* of the turning card (DrawEndingTurningCard) */
    u8 line;   /* the next one of the block of credits */
    u8 blank_lines;
    u8 scroll_row;  /* the next row of the screen map */
    u8 lines_drawn; /* their tiles are used in turn, 8 lines */
    u16 timer;      /* while scrolling, a quarter pixel a frame */
    u8 rows_after;  /* blank ones behind the last line */
    u8 order[70];
    u8 unused_57;
    struct ObjAnime objects[2]; /* the Winged Kuribohs of the card */
};

extern struct EndingScreen EndingScreen;

#define CONGRATULATIONS_BLEND \
    (BLDCNT_STD | BLDCNT_BG2 | (BLDCNT_BG1 | BLDCNT_BG3 | BLDCNT_OBJ | BLDCNT_BACKDROP) << 8)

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
                EndingScreen.count = 0;                \
                __VA_ARGS__;                           \
            }                                          \
            return 0;                                  \
        }                                              \
        EndingScreen.part_step = 0;                    \
        EndingScreen.substep = 0;                      \
        EndingScreen.count = 0;                        \
        return 1;                                      \
    }

#endif
