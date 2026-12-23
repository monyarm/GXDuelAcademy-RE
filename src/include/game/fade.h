#ifndef GAME_FADE_H
#define GAME_FADE_H

#include "game/gfx.h"
#include "structs/SysState.h"

#define FADE_STEPS 31

/* The fades: `speed` steps per call, 1 once they are over.  `control` is what REG_BLDCNT gets: all
   layers with the effect 3 (darken) or 2 (brighten). */
#define FADE_TO_BLACK 0x3FFF
#define FADE_TO_WHITE 0x3FBF

/* hides the screen */
#define DEFINE_FADE_OUT(name, params, control)                               \
    s32 name params {                                                        \
        REG_BLDCNT = control;                                                \
        if (SysState.fade < (u32)FADE_STEPS) {                               \
            SysState.fade += speed;                                          \
            if (SysState.fade > (u32)FADE_STEPS) SysState.fade = FADE_STEPS; \
        }                                                                    \
        REG_BLDY = SysState.fade;                                            \
        if (SysState.fade < (u32)FADE_STEPS) return 0;                       \
        return 1;                                                            \
    }

/* shows it again */
#define DEFINE_FADE_IN(name, params, control)              \
    s32 name params {                                      \
        if (SysState.fade > speed) SysState.fade -= speed; \
        else SysState.fade = 0;                            \
        if (SysState.fade != 0) {                          \
            REG_BLDY = SysState.fade;                      \
            REG_BLDCNT = control;                          \
            return 0;                                      \
        }                                                  \
        ClearScreenFade();                                 \
        return 1;                                          \
    }

#endif
