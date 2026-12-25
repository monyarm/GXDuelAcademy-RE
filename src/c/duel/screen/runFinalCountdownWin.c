#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 bg_final_countdown_pal_0[];
void SetScreenWhite(void);
void ShakeBg2(s32 x, s32 y);
s32 FadeInFromWhite(s32 speed);
void FadeOutMusic(void);

/* where the picture of BG 2 comes to rest, and how long a still one stays */
#define PICTURE_X   (256 + 8)
#define PICTURE_Y   136
#define WAIT_FRAMES 32
/* the left edge of the flame and of the spirals */
#define EFFECT_X OBJ_X(-8)

/* 1 at the end or once B is pressed */
s32 RunFinalCountdownWin(void) {
    if (!(SysState.keys_pressed & KEY_B)) {
        switch (SpecialWinScreen.step) {
            case 0:
                if (SpecialWinScreen.substep++ > WAIT_FRAMES) NEXT_PICTURE();
                return 0;
            case 1: {
                s32 i;

                for (i = 0; i < 2; i++) (&REG_BG2VOFS)[i * 2] = PICTURE_Y - SpecialWinScreen.substep;
                if (SpecialWinScreen.substep++ >= PICTURE_Y) {
                    REG_BG2HOFS = PICTURE_X;
                    NEXT_PICTURE();
                }
                return 0;
            }
            case 2:
                ObjAnimeDraw(GetWinEffect(0), SCREEN_POSITION(EFFECT_X, 0), 0, 0);
                if (!ObjAnimeUpdate(GetWinEffect(0))) {
                    ObjAnimeSetAnim(GetWinEffect(0), 1, 1);
                    NEXT_PICTURE();
                }
                return 0;
            case 3:
                ObjAnimeDraw(GetWinEffect(0), SCREEN_POSITION(EFFECT_X, 0), 0, 0);
                ObjAnimeUpdate(GetWinEffect(0));
                if (SpecialWinScreen.substep % 8 == 0) {
                    LoadDataInWordChuncks(BG_PALETTE(3),
                                          bg_final_countdown_pal_0 + (SpecialWinScreen.substep / 8 + 4) * 32,
                                          32);
                }
                if (SpecialWinScreen.substep++ > 30) {
                    REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG1) | BLDCNT_BOT(BLDCNT_BG2 | BLDCNT_BG3);
                    REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
                    REG_DISPCNT |= DISPCNT_BG1;
                    NEXT_PICTURE();
                }
                return 0;
            case 4:
                ObjAnimeDraw(GetWinEffect(0), SCREEN_POSITION(EFFECT_X, 0), 0, 0);
                ObjAnimeUpdate(GetWinEffect(0));
                if (SpecialWinScreen.substep / 8 & 1) REG_BG1HOFS = 8;
                else REG_BG1HOFS = PICTURE_X;
                REG_BLDALPHA =
                    BLEND_WEIGHTS(SpecialWinScreen.substep / 4, BLEND_FULL - SpecialWinScreen.substep / 4);
                SpecialWinScreen.substep++;
                if (SpecialWinScreen.substep > 63) NEXT_PICTURE();
                return 0;
            case 5:
                ObjAnimeDraw(GetWinEffect(0), SCREEN_POSITION(EFFECT_X, 0), 0, 0);
                ObjAnimeUpdate(GetWinEffect(0));
                if (SpecialWinScreen.substep++ > WAIT_FRAMES) {
                    REG_WIN0H = FULL_WIDTH;
                    REG_WIN0V = WINDOW_RANGE(PICTURE_Y, SCREEN_HEIGHT);
                    REG_WININ = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_BLD;
                    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
                    REG_DISPCNT |= DISPCNT_WIN0;
                    NEXT_PICTURE();
                }
                return 0;
            case 6: {
                s32 i;

                ObjAnimeDraw(GetWinEffect(0), SCREEN_POSITION(EFFECT_X, -SpecialWinScreen.substep + 512), 0,
                             0);
                ObjAnimeUpdate(GetWinEffect(0));
                for (i = 0; i < 3; i++) (&REG_BG1VOFS)[i * 2] = SpecialWinScreen.substep;
                if (SpecialWinScreen.substep++ >= PICTURE_Y) NEXT_PICTURE();
                return 0;
            }
            case 7:
                if (SpecialWinScreen.substep++ > WAIT_FRAMES) {
                    REG_WIN0H = FULL_WIDTH;
                    REG_WIN0V = WINDOW_RANGE(0, SCREEN_HEIGHT / 2);
                    REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                    REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
                    NEXT_PICTURE();
                }
                return 0;
            case 8:
                ShakeBg2(PICTURE_X, PICTURE_Y);
                if (SpecialWinScreen.substep++ > WAIT_FRAMES) NEXT_PICTURE();
                return 0;
            case 9: {
                s32 level = SpecialWinScreen.substep * BLEND_FULL / 128;
                s32 y = SpecialWinScreen.substep * 2 / 3;

                ObjAnimeDraw(GetWinEffect(1), SCREEN_POSITION(EFFECT_X, 512 + 96 - y), 0, 0);
                ObjAnimeUpdate(GetWinEffect(1));
                ShakeBg2(PICTURE_X, PICTURE_Y);
                REG_WIN0V = (u8)(SCREEN_HEIGHT / 2 - SpecialWinScreen.substep < 0
                                     ? 0
                                     : SCREEN_HEIGHT / 2 - SpecialWinScreen.substep);
                REG_BLDALPHA = BLEND_WEIGHTS(level, BLEND_FULL - level);
                SpecialWinScreen.substep++;
                if (SpecialWinScreen.substep > 95) {
                    GetWinEffect(1)->obj_mode = 0;
                    ClearScreenFade();
                    NEXT_PICTURE();
                }
                return 0;
            }
            case 10:
                ObjAnimeDraw(&SpecialWinScreen.effects[1], SCREEN_POSITION(EFFECT_X, 32), 0, 0);
                ObjAnimeUpdate(&SpecialWinScreen.effects[1]);
                ShakeBg2(PICTURE_X, PICTURE_Y);
                REG_DISPCNT &= ~DISPCNT_WIN0;
                REG_BLDCNT = BLDCNT_WHITE | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) |
                             BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                NEXT_PICTURE();
                return 0;
            case 11: {
                s32 brightness = SpecialWinScreen.substep / 4;

                if (brightness > 31) brightness = 31;
                ObjAnimeDraw(GetWinEffect(1), SCREEN_POSITION(EFFECT_X, 32), 0, 0);
                ObjAnimeUpdate(GetWinEffect(1));
                ShakeBg2(PICTURE_X, PICTURE_Y - SpecialWinScreen.substep / 2);
                REG_BLDY = brightness;
                if (SpecialWinScreen.substep++ > 63) {
                    REG_DISPCNT = 0;
                    *(vu16 *)BG_COLOR(0) = 0;
                    SetScreenWhite();
                    NEXT_PICTURE();
                }
                return 0;
            }
            case 12:
                if (FadeInFromWhite(1)) NEXT_PICTURE();
                return 0;
        }
    }
    FadeOutMusic();
    return 1;
}
