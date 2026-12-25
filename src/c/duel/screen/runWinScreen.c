#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_win_pal_0[];
extern const u8 ui_duel_text_win[];

#define LETTER_W 0x200, OBJ_64x64, SCREEN_POSITION(56, 34)
#define LETTER_I 0x300, OBJ_32x64, SCREEN_POSITION(112, 34)
#define LETTER_N 0x208, OBJ_64x64, SCREEN_POSITION(128, 34)

/* a letter that changes its size for 18 frames, and its colors with it */
#define DRAW_ARRIVING(letter, frames) DRAW_ARRIVING_(letter, frames)
#define DRAW_ARRIVING_(tile, shape, position, frames) \
    progress = (frames) * 128 / 18;                   \
    AddScaledOamEntry(position, shape, OBJ_TILE(tile, 0, 15 - (frames) / 3), EvenScale(progress + 128))

#define DRAW_STANDING(letter)                 DRAW_STANDING_(letter)
#define DRAW_STANDING_(tile, shape, position) AddOamEntry(position, shape, OBJ_TILE(tile, 0, 10))

#define DRAW_LEAVING(tile, shape, x)                                              \
    AddScaledOamEntry(SCREEN_POSITION(512 + (x), 512 + 2), (shape) | OBJ_BLENDED, \
                      OBJ_TILE(tile, 0, DuelState.screen_substep / 4 + 10),       \
                      EvenScale((u16)(256 - progress)))

static inline u32 EvenScale(u32 scale) {
    return (u16)scale | scale << 16;
}

/* the letters of "WIN" come one after the other, stay and fade while they part; 1 at the end */
u16 RunWinScreen(void) {
    u16 progress;

    switch (DuelState.screen_step) {
        case 0:
            LoadDataInWordChuncks(OBJ_PALETTE(10), ui_duel_text_win_pal_0, 192);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), ui_duel_text_win, 16, 16);
            DuelFieldState.scratch = 0;
            DuelState.screen_step++;
            PlaySfx(SOUND_DUEL_WIN);
            return 0;
        case 1:
            if (DuelState.screen_substep / 3 > 4u) {
                DRAW_ARRIVING(LETTER_I, DuelFieldState.scratch);
                DuelFieldState.scratch++;
            }
            DRAW_ARRIVING(LETTER_W, DuelState.screen_substep);
            if (++DuelState.screen_substep > 17u) {
                DuelState.screen_substep = DuelFieldState.scratch;
                DuelFieldState.scratch = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 2:
            if (DuelState.screen_substep / 3 > 4u) {
                DRAW_ARRIVING(LETTER_N, DuelFieldState.scratch);
                DuelFieldState.scratch++;
            }
            DRAW_ARRIVING(LETTER_I, DuelState.screen_substep);
            DRAW_STANDING(LETTER_W);
            if (++DuelState.screen_substep > 17u) {
                DuelState.screen_substep = DuelFieldState.scratch;
                DuelFieldState.scratch = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 3:
            DRAW_ARRIVING(LETTER_N, DuelState.screen_substep);
            DRAW_STANDING(LETTER_W);
            DRAW_STANDING(LETTER_I);
            if (++DuelState.screen_substep > 17u) {
                DuelState.screen_substep = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 4:
            DRAW_STANDING(LETTER_W);
            DRAW_STANDING(LETTER_I);
            DRAW_STANDING(LETTER_N);
            if (++DuelState.screen_substep > 48u) {
                REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDALPHA = BLDALPHA_BUILD(16, 0);
                DuelState.screen_substep = 0;
                DuelState.screen_step++;
            }
            return 0;
        case 5: {
            u16 parted;

            REG_BLDALPHA =
                (u8)(16 - DuelState.screen_substep * 16 / 24) | (u8)(DuelState.screen_substep * 16 / 24) << 8;
            progress = DuelState.screen_substep * 4;
            parted = DuelState.screen_substep * 32 / 24;
            DRAW_LEAVING(0x200, OBJ_64x64, 24 - parted);
            DRAW_LEAVING(0x300, OBJ_32x64, 96);
            DRAW_LEAVING(0x208, OBJ_64x64, 96 + parted);
            DuelState.screen_substep += 2;
            if (DuelState.screen_substep > 24u) DuelState.screen_step++;
            return 0;
        }
        case 6:
            DuelState.screen_step++;
            return 0;
    }
    ClearScreenFade();
    return 1;
}
