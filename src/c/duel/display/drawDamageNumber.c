#include "global.h"
#include "game/gfx.h"
#include "game/duel_tiles.h"
#include "structs/SaveData.h"

/* a number and its sign, right-aligned to x */
void DrawDamageNumber(s32 x, s32 y, s32 number, s32 palette) {
    s32 signed_number = number;
    s32 tile;

    if (number < 0) number = -number;
    tile = SAVE_SIMPLE_BATTLE ? DUEL_TILE_LP_DIGITS : DUEL_TILE_BATTLE_LP_DIGITS;
    x -= 12;
    while (1) {
        s32 digit = number % 10;

        AddOamEntry(POSITION(x, y), OBJ_16x16, OBJ_TILE(tile + LP_DIGIT(digit), 0, palette));
        x -= 12;
        number /= 10;
        if (number == 0) {
            if (signed_number != 0)
                AddOamEntry(POSITION(x, y), OBJ_16x16, OBJ_TILE(tile + LP_SIGN, 0, palette));
            break;
        }
    }
}
