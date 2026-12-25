#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

/* a number and its sign, right-aligned to x */
void DrawDamageNumber(s32 x, s32 y, s32 number, s32 palette) {
    s32 signed_number = number;
    s32 tile;

    if (number < 0) number = -number;
    tile = SaveData.cards[0].simple_battle ? 0x1C0 : 0x20;
    x -= 12;
    while (1) {
        s32 digit = number % 10;

        AddOamEntry(POSITION(x, y), OBJ_16x16, OBJ_TILE(tile + digit * 2, 0, palette));
        x -= 12;
        number /= 10;
        if (number == 0) {
            if (signed_number != 0) AddOamEntry(POSITION(x, y), OBJ_16x16, OBJ_TILE(tile + 22, 0, palette));
            break;
        }
    }
}
