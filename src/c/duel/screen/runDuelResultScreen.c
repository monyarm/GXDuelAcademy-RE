#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

extern const u8 *const result_banner_palettes[];
extern const u8 *const *const result_banner_images[];

#define BANNER_TILE    0x200
#define BANNER_PALETTE 10 /* the first of the colors it goes through */
#define COLORS         6
#define COLOR_FRAMES   4
#define STEP_FRAMES    32
#define TOP            32

#define HALF_POSITION(i, y) (((i) * 64 + 56) | (y) << 16)
#define HALF_TILE(i)        OBJ_TILE((i) * 8 + BANNER_TILE, 0, color + BANNER_PALETTE)

/* "SUCCEEDED" or "FAILED" of a duel with a task, in two halves; 1 at the end */
u16 RunDuelResultScreen(u16 succeeded) {
    s32 english = !IS_JAPANESE_ROM();
    u16 color = (u16)(SysState.frame_count % 23u) / COLOR_FRAMES % (u32)COLORS;
    s32 i;

    switch (DuelState.screen_step) {
        case 0:
            LoadDataInWordChuncks(OBJ_PALETTE(BANNER_PALETTE), result_banner_palettes[succeeded],
                                  COLORS * 32);
            LoadTiles2D(OBJ_TILE_ADDRESS(BANNER_TILE), result_banner_images[succeeded][english], 2 * 8, 8);
            DuelState.screen_step++;
            return 0;
        case 1:
            if (succeeded) {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(HALF_POSITION(i, TOP), OBJ_64x64, HALF_TILE(i),
                                      OBJ_SCALE(SCALE_ONE, 5 * SCALE_ONE - DuelFieldState.frames * 34));
                }
            } else {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(
                        HALF_POSITION(i, DuelFieldState.frames * 4 + 512 + TOP + 8 - STEP_FRAMES * 4),
                        OBJ_64x64, HALF_TILE(i),
                        DuelFieldState.frames / 4 == STEP_FRAMES / 4 ? OBJ_SCALE(SCALE_ONE, SCALE_ONE + 32)
                                                                     : OBJ_SCALE(SCALE_ONE, SCALE_ONE));
                }
            }
            if (succeeded) {
                if (DuelFieldState.frames / 4 == STEP_FRAMES / 4) PlaySfx(SOUND_SUCCESS);
            } else {
                if (DuelFieldState.frames / 4 == STEP_FRAMES / 4) PlaySfx(SOUND_FAILURE);
            }
            if (++DuelFieldState.frames > (u32)STEP_FRAMES) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 2:
            if (succeeded) {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(
                        HALF_POSITION(i, TOP), OBJ_64x64, HALF_TILE(i),
                        DuelFieldState.frames / 4 <= 4u
                            ? OBJ_SCALE(SCALE_ONE, DuelFieldState.frames * 4 + SCALE_ONE * 3 / 4)
                            : OBJ_SCALE(SCALE_ONE, SCALE_ONE));
                }
            } else {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(HALF_POSITION(i, TOP + 8 - DuelFieldState.frames / 4), OBJ_64x64,
                                      HALF_TILE(i),
                                      OBJ_SCALE(SCALE_ONE, SCALE_ONE + 16 - DuelFieldState.frames));
                }
            }
            if (++DuelFieldState.frames > (u32)STEP_FRAMES) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 3:
            for (i = 0; i < 2; i++) {
                AddOamEntry(HALF_POSITION(i, TOP), OBJ_64x64, HALF_TILE(i));
            }
            if (++DuelFieldState.frames >= (u32)STEP_FRAMES) {
                DuelFieldState.frames = 0;
                REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
                DuelState.screen_step++;
            }
            return 0;
        case 4:
            if (succeeded) {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(i * 64 + 24, OBJ_64x64 | OBJ_BLENDED, HALF_TILE(i),
                                      OBJ_SCALE(SCALE_ONE, SCALE_ONE - DuelFieldState.frames * 10 / 4));
                }
            } else {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(i * 64 + 24, OBJ_64x64 | OBJ_BLENDED, HALF_TILE(i),
                                      OBJ_SCALE(SCALE_ONE, DuelFieldState.frames * 4 + SCALE_ONE));
                }
            }
            REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - DuelFieldState.frames / 2, DuelFieldState.frames / 2);
            if (++DuelFieldState.frames > (u32)STEP_FRAMES) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 5:
            DuelState.screen_step++;
            return 0;
    }
    ClearScreenFade();
    return 1;
}
