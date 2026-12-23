#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

/* "DP" and an amount */
void F_080D7354(u32 points) {
    AddOamEntry(SCREEN_POSITION(154, 0), 64, 0x1030);
    AddOamEntry(SCREEN_POSITION(223, 4), 0x4000, 0x101A);
    if (points > DUEL_POINTS_MAX) points = DUEL_POINTS_MAX;
    DrawObjNumber(points, 224, 4, 8, 0, 1);
}
