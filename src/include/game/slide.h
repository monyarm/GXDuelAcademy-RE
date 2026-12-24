#ifndef GAME_SLIDE_H
#define GAME_SLIDE_H

#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"

/* A panel sliding in from the right in 60 frames and out again: BG1 and BG2 scroll line by line in the
   HBlank interrupt, and draw writes the lines' offsets for the frame. */
void SlideOutFiveRows(u32, u32 frame, void *lines);
void SlideInRows(u32, u32, u32 frame, void *lines);

#define DEFINE_SLIDE_IN(name, timer, draw) \
    s32 name(void) {                       \
        if (timer++ >= 60) {               \
            REG_IME = 0;                   \
            REG_IE &= ~IE_HBLANK;          \
            REG_IME = 1;                   \
            REG_BG1HOFS = 0;               \
            REG_BG2HOFS = 0;               \
            timer = 0;                     \
            return 1;                      \
        }                                  \
        draw;                              \
        return 0;                          \
    }

#define DEFINE_SLIDE_OUT(name, timer, draw) \
    s32 name(void) {                        \
        u16 left = timer--;                 \
        if (left == 0) {                    \
            REG_IME = 0;                    \
            REG_IE &= ~IE_HBLANK;           \
            REG_IME = 1;                    \
            REG_BG1HOFS = 272;              \
            REG_BG2HOFS = 272;              \
            timer = 0;                      \
            return 1;                       \
        }                                   \
        draw;                               \
        return 0;                           \
    }

#endif
