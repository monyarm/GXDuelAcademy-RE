#include "global.h"

/* of BG2 and BG3 */
void ResetBgAffine(void) {
    REG_BG2X = 0;
    REG_BG2Y = 0;
    REG_BG2PA = 0x100;
    REG_BG2PB = 0;
    REG_BG2PC = 0;
    REG_BG2PD = 0x100;
    REG_BG3X = 0;
    REG_BG3Y = 0;
    REG_BG3PA = 0x100;
    REG_BG3PB = 0;
    REG_BG3PC = 0;
    REG_BG3PD = 0x100;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
}
