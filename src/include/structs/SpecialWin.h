#ifndef SPECIAL_WIN_H
#define SPECIAL_WIN_H

#include "structs/ObjAnime.h"

enum SpecialWinKind
{
    WIN_EXODIA,
    WIN_DESTINY_BOARD,
    WIN_FINAL_COUNTDOWN
};

/* the display of a win that is not by Life Points */
struct SpecialWin
{
    enum SpecialWinKind kind:4;
    u16 step:8;
    u16 substep:8 __attribute__((packed));
    u16 frames:8 __attribute__((packed));
    u16 picture_frames:8 __attribute__((packed)); /* of Exodia's hand, whose pictures `frames` counts */
    u16 flame_frames:8;                           /* of Final Countdown's flame being lit */
    u32 unused_4_12:20;
    struct ObjAnime effects[2];
    struct ObjAnime letters[5]; /* of the Destiny Board */
};
ASSERT_SIZE(SpecialWin, 0x94);

extern struct SpecialWin SpecialWinScreen;

/* a plain block: as a do-while RunFinalCountdownWin gets other registers */
#define NEXT_PICTURE()                \
    {                                 \
        SpecialWinScreen.substep = 0; \
        SpecialWinScreen.step++;      \
    }
#define NEXT_SUBSTEP()               \
    do {                             \
        SpecialWinScreen.frames = 0; \
        SpecialWinScreen.substep++;  \
    } while (0)

/* functions, not macros: in a loop old_agbcc computes the address differently */
static inline struct ObjAnime *GetWinEffect(u32 i) {
    return &SpecialWinScreen.effects[i];
}
static inline struct ObjAnime *GetWinLetter(u32 i) {
    return &SpecialWinScreen.letters[i];
}

#endif
