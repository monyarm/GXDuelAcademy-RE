#ifndef GAME_CREDITS_H
#define GAME_CREDITS_H

#include "global.h"
#include "structs/EndingScreen.h"

#define CREDITS_MAP ((u8 *)&VRAM + 0xF800)
/* a line has a canvas of 30 x 2 tiles */
#define CREDITS_LINE_TILES(line) ((u8 *)&VRAM + 0x8000 + ((line) * 60 + 1) * 32)

/* steps 1 to 4 of a page of credits: the text fades in, stays, fades out, and the screen stays empty */
#define FADE_CREDITS_CASES                                                                        \
    case 1:                                                                                       \
        EndingScreen.timer++;                                                                     \
        REG_BLDALPHA = (u8)(EndingScreen.timer >> 1) | (u8)(16 - (EndingScreen.timer >> 1)) << 8; \
        if (EndingScreen.timer > 31) {                                                            \
            EndingScreen.timer = 0;                                                               \
            EndingScreen.substep++;                                                               \
        }                                                                                         \
        return 0;                                                                                 \
    case 2:                                                                                       \
        if (EndingScreen.timer++ > 191) {                                                         \
            EndingScreen.timer = 0;                                                               \
            EndingScreen.substep++;                                                               \
        }                                                                                         \
        return 0;                                                                                 \
    case 3:                                                                                       \
        EndingScreen.timer++;                                                                     \
        REG_BLDALPHA = (u8)(16 - (EndingScreen.timer >> 1)) | (u8)(EndingScreen.timer >> 1) << 8; \
        if (EndingScreen.timer > 31) {                                                            \
            EndingScreen.timer = 0;                                                               \
            EndingScreen.substep++;                                                               \
        }                                                                                         \
        return 0;                                                                                 \
    case 4:                                                                                       \
        if (EndingScreen.timer++ > 95) {                                                          \
            EndingScreen.timer = 0;                                                               \
            EndingScreen.substep++;                                                               \
        }                                                                                         \
        return 0;

#endif
