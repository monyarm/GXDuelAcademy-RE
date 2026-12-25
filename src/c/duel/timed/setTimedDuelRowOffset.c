#include "global.h"
#include "game/irq.h"
#include "structs/ScreenWork.h"

void TimedDuelRowHBlank(void);

void SetTimedDuelRowOffset(u16 offset) {
    s32 i;

    for (i = 0; i < 240; i++) ((u16 *)&ScreenWork)[i] = offset;
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[IRQ_HBLANK] = (u32)TimedDuelRowHBlank;
    REG_IME = 1;
    REG_IME = 0;
    REG_IE |= IE_HBLANK;
    REG_IME = 1;
}
