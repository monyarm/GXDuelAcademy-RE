#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_win_pal_0[];

/* the tiles of ui_duel_text_win, and the first of its palettes */
#define TILE_W   DUEL_TILE_BANNER
#define TILE_I   (TILE_W + 0x100)
#define TILE_N   (TILE_W + 8)
#define PALETTE  BANNER_PALETTE
#define PALETTES BANNER_COLORS
#define TOP      34

#define ARRIVE_FRAMES 18
#define STAND_FRAMES  48
#define LEAVE_FRAMES  24
#define PART_DISTANCE 32

/* each: the tile, the shape and the place */
#define LETTER_W TILE_W, OBJ_64x64, SCREEN_POSITION(56, TOP)
#define LETTER_I TILE_I, OBJ_32x64, SCREEN_POSITION(112, TOP)
#define LETTER_N TILE_N, OBJ_64x64, SCREEN_POSITION(128, TOP)

/* a letter that changes its size for ARRIVE_FRAMES, and its colors with it */
#define DRAW_ARRIVING(letter, frames) DRAW_ARRIVING_(letter, frames)
#define DRAW_ARRIVING_(tile, shape, position, frames)                                            \
    progress = (frames) * (SCALE_ONE / 2) / ARRIVE_FRAMES;                                       \
    AddScaledOamEntry(position, shape, OBJ_TILE(tile, 0, PALETTE + PALETTES - 1 - (frames) / 3), \
                      EvenScale(progress + SCALE_ONE / 2))

#define DRAW_STANDING(letter)                 DRAW_STANDING_(letter)
#define DRAW_STANDING_(tile, shape, position) AddOamEntry(position, shape, OBJ_TILE(tile, 0, PALETTE))

#define DRAW_LEAVING(tile, shape, x)                                              \
    AddScaledOamEntry(SCREEN_POSITION(512 + (x), 512 + 2), (shape) | OBJ_BLENDED, \
                      OBJ_TILE(tile, 0, DuelState.screen_substep / 4 + PALETTE),  \
                      EvenScale((u16)(SCALE_ONE - progress)))

/* before the one that arrives stands */
#define NEXT_LETTER_COMES() (DuelState.screen_substep / 3 >= 5)

static inline u32 EvenScale(u32 scale) {
    return HALVES((u16)scale, scale);
}

/* the letters of "WIN" come one after the other, stay and fade while they part; 1 at the end */
u16 RunWinScreen(void) {
    u16 progress;

    switch (DuelState.screen_step) {
        case 0:
            LOAD_PALETTES(OBJ_PALETTE(PALETTE), ui_duel_text_win_pal_0, PALETTES);
            LOAD_SHEET(OBJ_TILE_ADDRESS(TILE_W), ui_duel_text_win);
            DuelFieldState.scratch = 0;
            DuelState.screen_step++;
            PlaySfx(SOUND_DUEL_WIN);
            return 0;
        case 1:
            if (NEXT_LETTER_COMES()) {
                DRAW_ARRIVING(LETTER_I, DuelFieldState.scratch);
                DuelFieldState.scratch++;
            }
            DRAW_ARRIVING(LETTER_W, DuelState.screen_substep);
            if (++DuelState.screen_substep >= ARRIVE_FRAMES) {
                DuelState.screen_substep = DuelFieldState.scratch;
                DuelFieldState.scratch = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 2:
            if (NEXT_LETTER_COMES()) {
                DRAW_ARRIVING(LETTER_N, DuelFieldState.scratch);
                DuelFieldState.scratch++;
            }
            DRAW_ARRIVING(LETTER_I, DuelState.screen_substep);
            DRAW_STANDING(LETTER_W);
            if (++DuelState.screen_substep >= ARRIVE_FRAMES) {
                DuelState.screen_substep = DuelFieldState.scratch;
                DuelFieldState.scratch = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 3:
            DRAW_ARRIVING(LETTER_N, DuelState.screen_substep);
            DRAW_STANDING(LETTER_W);
            DRAW_STANDING(LETTER_I);
            if (++DuelState.screen_substep >= ARRIVE_FRAMES) {
                DuelState.screen_substep = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 4:
            DRAW_STANDING(LETTER_W);
            DRAW_STANDING(LETTER_I);
            DRAW_STANDING(LETTER_N);
            if (++DuelState.screen_substep > STAND_FRAMES) {
                REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
                DuelState.screen_substep = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 5: {
            u16 parted;

            REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - DuelState.screen_substep * BLEND_FULL / LEAVE_FRAMES,
                                         DuelState.screen_substep * BLEND_FULL / LEAVE_FRAMES);
            progress = DuelState.screen_substep * 4;
            parted = DuelState.screen_substep * PART_DISTANCE / LEAVE_FRAMES;
            DRAW_LEAVING(TILE_W, OBJ_64x64, 24 - parted);
            DRAW_LEAVING(TILE_I, OBJ_32x64, 96);
            DRAW_LEAVING(TILE_N, OBJ_64x64, 96 + parted);
            DuelState.screen_substep += 2;
            if (DuelState.screen_substep > LEAVE_FRAMES) DuelState.screen_step++;
            return 0;
        }
        case 6:
            DuelState.screen_step++;
            return 0;
    }
    ClearScreenFade();
    return 1;
}
