#ifndef DUEL_END_SCREEN_H
#define DUEL_END_SCREEN_H

#include "structs/ObjAnime.h"

/* the end of a duel and its results (duel_end_steps) */
struct DuelEndScreen
{
    u8 final:1; /* 0: a match goes on, these are the results so far */
    u16 step:8 __attribute__((packed));
    u16 unused_0_9:7;
    u16 height; /* of the results, in pixels */
    s16 scroll;
    u8 unused_6[2];
    struct ObjAnime arrow; /* drawn left and right of results that do not fit the window */
};
ASSERT_SIZE(DuelEndScreen, 0x1C);

extern struct DuelEndScreen DuelEndScreen;

#endif
