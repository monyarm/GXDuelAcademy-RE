#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

/* "DP" and an amount */
void F_080D7354(u32 points) {
    AddOamEntry(SCREEN_POSITION(154, 0), OBJ_16x16, OBJ_TILE(0x30, 0, 1));
    AddOamEntry(SCREEN_POSITION(223, 4), OBJ_16x8, OBJ_TILE(0x1A, 0, 1));
    if (points > DUEL_POINTS_MAX) points = DUEL_POINTS_MAX;
    DrawObjNumber(points, 224, 4, 8, 0, 1);
}
