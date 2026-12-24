#include "global.h"
#include "structs/Duelist.h"

void DrawBothLifePoints(void) {
    s32 *p0;
    p0 = (s32 *)&Duelist;
    DrawLifePoints(0, *p0);
    DrawLifePoints(1, p0[2754]);
}
