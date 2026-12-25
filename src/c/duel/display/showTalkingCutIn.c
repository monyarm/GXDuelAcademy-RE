#include "global.h"
#include "structs/DuelFieldState.h"
#include "audio_ids.h"
#include "game/cutin.h"
#include "game/gfx.h"
#include "game/objanime.h"

#define NEXT_STEP()            \
    DuelFieldState.frames = 0; \
    DuelFieldState.show_step++

/* the picture is two sprites: the face, which talks, over the body */
#define DRAW_PICTURE(x)                                                     \
    ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(x, 96), 0, 3); \
    ObjAnimeDraw(&DuelFieldState.objects[0], SCREEN_POSITION(x, 96), 0, 3)

u16 ShowTalkingCutIn(u32 character) {
    switch (DuelFieldState.show_step) {
        case 0:
            DuelFieldState.frames++;
            SHOW_ROWS(64 - DuelFieldState.frames * 2, DuelFieldState.frames * 2 + 64);
            if (DuelFieldState.frames > 15) {
                NEXT_STEP();
                PlaySfx(SOUND_CUTIN_1);
            }
            return 0;
        case 1:
            DRAW_PICTURE(376 - DuelFieldState.frames * 8);
            DuelFieldState.frames++;
            if (DuelFieldState.frames > 32) {
                NEXT_STEP();
            }
            return 0;
        case 2:
            DRAW_PICTURE(120);
            ObjAnimeUpdate(&DuelFieldState.objects[1]);
            if (CUTIN_TEXT_SPOKEN > CUTIN_TEXT_SPRITES * 32)
                ObjAnimeSetAnim(&DuelFieldState.objects[1], 2, 0);
            switch (DuelFieldState.text_step) {
                case 0:
                    CUTIN_TEXT_SPOKEN += 4;
                    break;
                case 1:
                case 2:
                    CUTIN_TEXT_SPOKEN += 2;
                    break;
            }
            if (SlideCutInText()) {
                NEXT_STEP();
            }
            return 0;
        case 3:
            DRAW_PICTURE(120);
            ObjAnimeUpdate(&DuelFieldState.objects[1]);
            DuelFieldState.frames++;
            SHOW_ROWS(DuelFieldState.frames * 2 + 32, 96 - DuelFieldState.frames * 2);
            if (DuelFieldState.frames > 15) {
                NEXT_STEP();
            }
            return 0;
        default:
            return 1;
    }
}
