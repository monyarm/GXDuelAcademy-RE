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
    u32 substep:8;
    u16 frames:8 __attribute__((packed));
    u16 unk_2_12:4;
    u32 unk_4;
    struct ObjAnime effects[2];
    struct ObjAnime letters[5]; /* of the Destiny Board */
};
ASSERT_SIZE(SpecialWin, 0x94);

extern struct SpecialWin SpecialWinScreen;

/* functions, not macros: in a loop old_agbcc computes the address differently */
static inline struct ObjAnime *GetWinEffect(u32 i) {
    return &SpecialWinScreen.effects[i];
}
static inline struct ObjAnime *GetWinLetter(u32 i) {
    return &SpecialWinScreen.letters[i];
}

#endif
