#include "global.h"

/* the screen's BG priorities and its blending */
void F_080A2DF0(void) {
    REG_BG0CNT &= ~BGCNT_PRIO_MASK;
    REG_BG0CNT |= BGCNT_PRIO(0);
    REG_BG1CNT &= ~BGCNT_PRIO_MASK;
    REG_BG1CNT |= BGCNT_PRIO(1);
    REG_BG2CNT &= ~BGCNT_PRIO_MASK;
    REG_BG2CNT |= BGCNT_PRIO(2);
    REG_BG3CNT &= ~BGCNT_PRIO_MASK;
    REG_BG3CNT |= BGCNT_PRIO(2);
    REG_BLDALPHA = 16;
    REG_BLDCNT = 0x3F3F;
}
