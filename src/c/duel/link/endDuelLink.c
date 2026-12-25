#include "global.h"
#include "game/irq.h"

void EndLink(void);

/* and the timer that runs beside it */
void EndDuelLink(void) {
    REG_IME = 0;
    REG_IE &= ~IE_TIMER2;
    REG_IME = 1;
    IrqHandlerTable[IRQ_TIMER2] = 0;
    EndLink();
}
