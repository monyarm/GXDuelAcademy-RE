#include "global.h"
#include "game/gfx.h"
#include "game/duel_tiles.h"
#include "structs/DuelFieldState.h"

/* what is still to come of a change of life points, beside the player's own */
void DrawLifePointsChange(u32 player, u32 amount, u16 gain) {
    s32 x = DuelFieldState.scratch_3 * 8 + 104;
    s32 y = 0;
    u8 changed;

    if (player == 0) y = 120;
    changed = amount != 0;
    do {
        AddOamEntry(POSITION(x, y), OBJ_16x16,
                    (DUEL_TILE_LP_DIGITS + amount % 10 * 2) | OBJ_TILE(0, 0, gain ? 5 : 6));
        x -= 12;
        amount /= 10;
    } while (amount != 0);
    if (changed)
        AddOamEntry(POSITION(x, y), OBJ_16x16,
                    (gain ? OBJ_TILE(0, 0, 5) : OBJ_TILE(0, 0, 6)) | (gain ? 0x1D4 : 0x1D6));
}
