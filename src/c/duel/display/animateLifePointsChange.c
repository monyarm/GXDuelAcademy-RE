#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const u8 ui_duel_lp_digits[];
void DrawLifePointsChange(u32 player, u32 amount, u32 gain);
void DrawLifePoints(u32 player, u32 points);

/* counts a player's life points up or down; 1 at the end */
s32 AnimateLifePointsChange(u32 player, u32 amount, u16 gain) {
    s32 digits = 0;
    s32 counts = 0;
    u32 rest;

    if (amount == 0) return 1;
    switch (DuelState.screen_step) {
        case 0:
            LoadTiles2D(OBJ_TILE_ADDRESS(0x1C0), ui_duel_lp_digits, 26, 2);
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
                DuelFieldState.scratch = 0;
                DuelFieldState.scratch_2 = 0;
            }
            return 0;
        case 2: {
            u32 counted;

            if (SysState.frame_count % (4 - SAVE_ANIMATION_SPEED) == 0) {
                if (gain) PlaySfx(SOUND_LP_GAIN);
                else PlaySfx(SOUND_LP_DAMAGE);
                counts = 1;
            }
            counted = DuelFieldState.scratch_2 << 16 | DuelFieldState.scratch;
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
            DuelFieldState.scratch = counted;
            DuelFieldState.scratch_2 = counted >> 16;
            if (rest == 0) {
                DuelFieldState.scratch = 0;
                DuelFieldState.scratch_2 = 0;
                DuelState.screen_step++;
            }
            return 0;
        }
    }
    return 1;
}
