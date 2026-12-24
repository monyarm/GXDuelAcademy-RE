#include "global.h"

s32 ShowExamChoiceTexts(void) {
    REG_BG2CNT &= ~BGCNT_8BPP;
    REG_DISPCNT |= DISPCNT_BG2;
    return 1;
}
