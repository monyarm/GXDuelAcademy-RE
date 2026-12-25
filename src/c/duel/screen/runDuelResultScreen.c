#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

extern const u8 *const result_banner_palettes[];
extern const u8 *const *const result_banner_images[];

#define HALF_POSITION(i, y) (((i) * 64 + 56) | (y) << 16)
#define HALF_TILE(i)        OBJ_TILE((i) * 8 + 0x200, 0, color + 10)

/* "SUCCEEDED" or "FAILED" of a duel with a task, in two halves; 1 at the end */
u16 RunDuelResultScreen(u16 succeeded) {
    s32 english = !IS_JAPANESE_ROM();
    u16 color = (u16)(SysState.frame_count % 23u) / 4 % 6u;
    s32 i;

    switch (DuelState.screen_step) {
        case 0:
            LoadDataInWordChuncks(OBJ_PALETTE(10), result_banner_palettes[succeeded], 192);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), result_banner_images[succeeded][english], 16, 8);
            DuelState.screen_step++;
            return 0;
        case 1:
            if (succeeded) {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(HALF_POSITION(i, 32), OBJ_64x64, HALF_TILE(i),
                                      OBJ_SCALE(256, 1280 - DuelFieldState.frames * 34));
                }
            } else {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(
                        HALF_POSITION(i, DuelFieldState.frames * 4 + 424), OBJ_64x64, HALF_TILE(i),
                        DuelFieldState.frames / 4 == 8 ? OBJ_SCALE(256, 288) : OBJ_SCALE(256, 256));
                }
            }
            if (succeeded) {
                if (DuelFieldState.frames / 4 == 8) PlaySfx(SOUND_SUCCESS);
            } else {
                if (DuelFieldState.frames / 4 == 8) PlaySfx(SOUND_FAILURE);
            }
            if (++DuelFieldState.frames > 32u) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 2:
            if (succeeded) {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(HALF_POSITION(i, 32), OBJ_64x64, HALF_TILE(i),
                                      DuelFieldState.frames / 4 <= 4u
                                          ? OBJ_SCALE(256, DuelFieldState.frames * 4 + 192)
                                          : OBJ_SCALE(256, 256));
                }
            } else {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(HALF_POSITION(i, 40 - DuelFieldState.frames / 4), OBJ_64x64,
                                      HALF_TILE(i), OBJ_SCALE(256, 272 - DuelFieldState.frames));
                }
            }
            if (++DuelFieldState.frames > 32u) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 3:
            for (i = 0; i < 2; i++) {
                AddOamEntry(HALF_POSITION(i, 32), OBJ_64x64, HALF_TILE(i));
            }
            if (++DuelFieldState.frames > 31u) {
                DuelFieldState.frames = 0;
                REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDALPHA = BLDALPHA_BUILD(16, 0);
                DuelState.screen_step++;
            }
            return 0;
        case 4:
            if (succeeded) {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(i * 64 + 24, OBJ_64x64 | OBJ_BLENDED, HALF_TILE(i),
                                      OBJ_SCALE(256, 256 - DuelFieldState.frames * 10 / 4));
                }
            } else {
                for (i = 0; i < 2; i++) {
                    AddScaledOamEntry(i * 64 + 24, OBJ_64x64 | OBJ_BLENDED, HALF_TILE(i),
                                      OBJ_SCALE(256, DuelFieldState.frames * 4 + 256));
                }
            }
            REG_BLDALPHA = BLEND_WEIGHTS(16 - DuelFieldState.frames / 2, DuelFieldState.frames / 2);
            if (++DuelFieldState.frames > 32u) {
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
