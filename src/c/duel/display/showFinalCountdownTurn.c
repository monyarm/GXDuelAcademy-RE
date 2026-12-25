#include "global.h"
#include "structs/SpriteLayout.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SpecialWin.h"

extern const u8 fx_fire_pal[];
extern const u8 fx_fire[];
extern const struct SpriteLayout fx_fire_layout[];
void PlayMusic(u32 song);
u32 GetFlamePosition(u32 index);
u32 GetCirclePosition(s32 radius, u8 angle, s32 n);

/* the flames of Final Countdown's turns stand in a circle and this turn's is lit; at the twentieth they turn and fly
   apart; 1 at the end */
u16 ShowFinalCountdownTurn(u16 turn) {
    s32 lit = 0;
    u32 position = SCREEN_POSITION(120, 8);
    s32 i;

    switch (SpecialWinScreen.step) {
        case 0:
            LoadDataInWordChuncks(OBJ_PALETTE(10), fx_fire_pal, 32);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), fx_fire, 16, 4);
            for (i = 0; i < 2; i++) {
                ObjAnimeInit(GetWinEffect(i), fx_fire_layout, OBJ_TILE_PALETTE(0x200, 10), 1);
                GetWinEffect(i)->tiles_2d = 1;
                ObjAnimeSetAnim(GetWinEffect(i), i, i);
            }
            SpecialWinScreen.flame_frames = 0;
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
            REG_BLDY = 0;
            SpecialWinScreen.step++;
            return 0;
        case 1:
            REG_BLDY = SpecialWinScreen.substep++;
            if (SpecialWinScreen.substep > 8u) {
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
            }
            return 0;
        case 2:
            for (i = 0; i < turn; i++) {
                if (i == turn - 1) {
                    if (SpecialWinScreen.flame_frames == 0) {
                        PlaySfx(SOUND_FINAL_COUNTDOWN_FLAME);
                        if (turn == 20) PlayMusic(MUSIC_FINAL_COUNTDOWN_WIN);
                    }
                    ObjAnimeDraw(&SpecialWinScreen.effects[0], position, 0, 0);
                    if (!ObjAnimeUpdate(&SpecialWinScreen.effects[0])) lit = 1;
                    SpecialWinScreen.flame_frames++;
                } else {
                    ObjAnimeDraw(&SpecialWinScreen.effects[1], position, 0, 0);
                }
                position = GetFlamePosition(i);
            }
            ObjAnimeUpdate(&SpecialWinScreen.effects[1]);
            if (lit) {
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
            }
            return 0;
        case 3:
            for (i = 0; i < turn; i++) {
                ObjAnimeDraw(&SpecialWinScreen.effects[1], position, 0, 0);
                position = GetFlamePosition(i);
            }
            ObjAnimeUpdate(&SpecialWinScreen.effects[1]);
            if (SpecialWinScreen.substep++ > 64u) {
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
                if (turn == 20) SpecialWinScreen.step++;
            }
            return 0;
        case 4:
            REG_BLDY = 8 - SpecialWinScreen.substep++;
            if (SpecialWinScreen.substep > 8u) return 1;
            return 0;
        case 5: {
            s32 radius = -56;

            for (i = 0; i < turn; i++) {
                position =
                    GetCirclePosition(SpecialWinScreen.substep * 2 + radius, SpecialWinScreen.substep * 2, i);
                ObjAnimeDraw(&SpecialWinScreen.effects[1], position, 0, 0);
            }
            ObjAnimeUpdate(&SpecialWinScreen.effects[1]);
            REG_BLDY = 8 - SpecialWinScreen.substep++;
            if (SpecialWinScreen.substep > 8u) {
                REG_BLDCNT = BLDCNT_WHITE | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP);
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
            }
            return 0;
        }
        case 6: {
            s32 brightness = SpecialWinScreen.substep * 2;
            s32 radius = -56;

            for (i = 0; i < turn; i++) {
                s32 growth = SpecialWinScreen.substep * 8 - 16;

                position = GetCirclePosition(radius - growth, SpecialWinScreen.substep * 2 + 16, i);
                ObjAnimeDraw(&SpecialWinScreen.effects[1], position, 0, 0);
            }
            ObjAnimeUpdate(&SpecialWinScreen.effects[1]);
            if (brightness > 31) brightness = 31;
            REG_BLDY = brightness;
            if (SpecialWinScreen.substep++ > 8u) {
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
            }
            return 0;
        }
    }
    return 1;
}
