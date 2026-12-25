#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
#include "game/gfx.h"
#include "game/duel_tiles.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void DrawLifePointsChange(u32 player, u32 amount, u32 gain);
void DrawLifePoints(u32 player, u32 points);

/* what is counted so far, a word in two halfwords */
#define GET_COUNTED() (DuelFieldState.scratch_2 << 16 | DuelFieldState.scratch)
#define SET_COUNTED(value)            \
    DuelFieldState.scratch = (value); \
    DuelFieldState.scratch_2 = (value) >> 16;

/* counts a player's life points up or down; 1 at the end */
s32 AnimateLifePointsChange(u32 player, u32 amount, u16 gain) {
    s32 digits = 0;
    s32 counts = 0;
    u32 rest;

    if (amount == 0) return 1;
    switch (DuelState.screen_step) {
        case 0:
            LOAD_SHEET(OBJ_TILE_ADDRESS(DUEL_TILE_LP_DIGITS), ui_duel_lp_digits);
            rest = amount;
            do {
                rest /= 10;
                digits++;
            } while (rest != 0);
            DuelFieldState.scratch_3 = digits + 1;
            DrawLifePointsChange(player, amount, gain);
            DuelFieldState.frames = 0;
            DuelState.screen_step++;
            return 0;
        case 1:
            DrawLifePointsChange(player, amount, gain);
            if (++DuelFieldState.frames > 1 << (5 - SAVE_ANIMATION_SPEED)) {
                DuelState.screen_step++;
                DuelFieldState.frames = 0;
                SET_COUNTED(0)
            }
            return 0;
        case 2: {
            u32 counted;

            if (SysState.frame_count % (4 - SAVE_ANIMATION_SPEED) == 0) {
                if (gain) PlaySfx(SOUND_LP_GAIN);
                else PlaySfx(SOUND_LP_DAMAGE);
                counts = 1;
            }
            counted = GET_COUNTED();
            rest = amount - counted;
            if (counted > amount) rest = 0;
            if (counts) {
                u32 step = 1;

                while (step < rest) step *= 10;
                step /= 10;
                if (step < 10) step = 10;
                counted += step;
                if (gain) DrawLifePoints(player, Duelist[player].life_points + counted);
                else if (counted > Duelist[player].life_points) DrawLifePoints(player, 0);
                else DrawLifePoints(player, Duelist[player].life_points - counted);
            }
            rest = amount - counted;
            if (counted > amount) rest = 0;
            DrawLifePointsChange(player, rest, gain);
            SET_COUNTED(counted)
            if (rest == 0) {
                SET_COUNTED(0)
                DuelState.screen_step++;
            }
            return 0;
        }
    }
    return 1;
}
