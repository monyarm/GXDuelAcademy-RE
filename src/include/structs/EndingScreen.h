#ifndef ENDING_SCREEN_H
#define ENDING_SCREEN_H

/* fields unk_<offset>[_<bit>] until named */
struct EndingScreen
{
    u8 step;      /* RunEnding */
    u8 part_step; /* of the credits, the congratulations and the card */
    u8 unk_2;
    u8 substep;
    u8 unk_4;
    u8 unk_5;
    u16 unk_6;
    u16 frame; /* of the turning card (F_080DA6AC) */
    u8 unk_A;
    u8 unk_B;
    u8 unk_C[2];
    u16 unk_E;
    u8 unk_10;
    u8 order[70]; /* of the cards of card_rotation_table */
    u8 unk_57;
};

extern struct EndingScreen EndingScreen;

/* runs one part of the ending, which starts over after its last step */
#define DEFINE_RUN_ENDING_PART(name, steps, RESET)     \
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
                RESET;                                 \
            }                                          \
            return 0;                                  \
        }                                              \
        EndingScreen.part_step = 0;                    \
        EndingScreen.substep = 0;                      \
        EndingScreen.unk_4 = 0;                        \
        return 1;                                      \
    }

#endif
