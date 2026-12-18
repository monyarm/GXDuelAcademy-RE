#include "global.h"
#include "structs/PlayerDuelData.h"

void F_08009EC0(void) {
    s32 *p0;
    p0 = (s32 *)&PlayerDuelData;
    F_08099BD0(0, *p0);
    F_08099BD0(1, p0[2754]);
}
