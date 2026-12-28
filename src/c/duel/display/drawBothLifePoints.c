#include "global.h"
#include "structs/Duelist.h"

void DrawBothLifePoints(void) {
    s32 *duelist_life_points;
    duelist_life_points = (s32 *)&Duelist;
    DrawLifePoints(0, *duelist_life_points);
    DrawLifePoints(1, duelist_life_points[2754]);
}
