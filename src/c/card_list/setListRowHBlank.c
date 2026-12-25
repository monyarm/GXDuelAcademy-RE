#include "global.h"
#include "game/screen.h"
#include "structs/CardListScreen.h"

void CardListVCount(void);

/* switches the HBlank handler that moves the list's rows on or off */
void SetListRowHBlank(u16 on, u16 name_width) {
    if (on) {
        REG_IME = 0;
        REG_IE &= ~2;
        IrqHandlerTable[IRQ_HBLANK] = (u32)CardListVCount;
        REG_IME = 1;
        REG_IME = 0;
        REG_IE |= 2;
        REG_IME = 1;
    } else {
        REG_IME = on;
        REG_IE &= ~2;
        REG_IME = 1;
        if (CardListScreen.rows_blended)
            REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BG0CNT &= ~3;
        REG_BG0CNT |= BGCNT_PRIO(1);
    }
    REG_BG0HOFS = 0;
    CardListScreen.name_scrolls = on;
    CardListScreen.name_column = 63;
    CardListScreen.name_scroll = 0;
    CardListScreen.name_width = name_width;
}
