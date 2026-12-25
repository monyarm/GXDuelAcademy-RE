#include "global.h"
#include "structs/DuelFieldState.h"
#include "audio_ids.h"
#include "game/cutin.h"
#include "game/gfx.h"
#include "game/objanime.h"

extern const s8 cutin_shake[2][10]; /* how far to the left and up, by frame */

#define NEXT_STEP()            \
    DuelFieldState.frames = 0; \
    DuelFieldState.show_step++

u16 ShowShakingCutIn(void) {
    switch (DuelFieldState.show_step) {
        case 0:
            ObjAnimeDraw(GetFieldObject(0), SCREEN_POSITION(120, 96), 0, 3);
            DuelFieldState.frames++;
            SHOW_ROWS(64 - DuelFieldState.frames * 2, DuelFieldState.frames * 2 + 64);
            if (DuelFieldState.frames > 15) {
                NEXT_STEP();
                PlaySfx(SOUND_CUTIN_2);
            }
            return 0;
        case 1:
            if (DuelFieldState.frames < 30) {
                ObjAnimeDraw(GetFieldObject(0),
                             POSITION(120 - cutin_shake[0][DuelFieldState.frames % 10],
                                      96 - cutin_shake[1][DuelFieldState.frames % 10]),
                             0, 3);
                DuelFieldState.frames++;
            } else ObjAnimeDraw(GetFieldObject(0), SCREEN_POSITION(120, 96), 0, 3);
            if (SlideCutInText()) {
                NEXT_STEP();
            }
            return 0;
        case 2:
            ObjAnimeDraw(GetFieldObject(0), SCREEN_POSITION(120, 96), 0, 3);
            DuelFieldState.frames++;
            SHOW_ROWS(DuelFieldState.frames * 2 + 32, 96 - DuelFieldState.frames * 2);
            if (DuelFieldState.frames > 15) {
                NEXT_STEP();
            }
            return 0;
    }
    return 1;
}
