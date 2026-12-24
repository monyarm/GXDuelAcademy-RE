#include "global.h"

extern u32 IrqHandlerTable[];
void EndLink(void);

/* and the timer that runs beside it */
void EndDuelLink(void) {
    REG_IME = 0;
    REG_IE &= ~IE_TIMER2;
    REG_IME = 1;
    IrqHandlerTable[6] = 0;
    EndLink();
}
