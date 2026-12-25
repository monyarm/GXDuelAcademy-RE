#include "global.h"
#include "structs/DuelFieldState.h"

/* on lines 23 to 103, BG0 scrolls and has the lowest priority */
void AnnounceMoveHBlank(void) {
    if ((u16)(REG_VCOUNT - 23) <= 80) {
        REG_BG0CNT |= BGCNT_PRIO(3);
        REG_BG0HOFS = DuelFieldState.scratch_3;
    } else {
        REG_BG0CNT &= ~3;
        REG_BG0HOFS = 0;
    }
}
