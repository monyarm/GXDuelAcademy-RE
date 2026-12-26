#include "global.h"
#include "game/irq.h"
#include "structs/ScreenWork.h"

void ScrollLine(void);

/* every line of BG1 at the same place, to begin with; from now on ScrollLine sets each before it is drawn */
void StartLineScroll(u16 x) {
    s32 i;

    for (i = 0; i < 240; i++) LineScroll[i] = x;
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[IRQ_HBLANK] = (u32)ScrollLine;
    REG_IME = 1;
    REG_IME = 0;
    REG_IE |= IE_HBLANK;
    REG_IME = 1;
}
