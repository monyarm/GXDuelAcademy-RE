#include "global.h"
#include "structs/CardListScreen.h"

/* the line interrupt of the card list: background 0 is in front from line 147 on */
void CardListVCount(void) {
    u16 line = REG_VCOUNT;

    if ((u16)(line - 115) <= 10) {
        if (CardListScreen.rows_blended) REG_BLDCNT = 0;
        REG_BG0CNT &= ~BGCNT_PRIO_MASK & 0xFFFF;
        REG_BG0CNT |= BGCNT_PRIO(2);
        REG_BG0HOFS = CardListScreen.name_scroll;
    } else if ((u16)(line - 147) <= 10) {
        if (CardListScreen.rows_blended)
            REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BG0CNT &= ~BGCNT_PRIO_MASK & 0xFFFF;
        REG_BG0CNT |= BGCNT_PRIO(1);
        REG_BG0HOFS = 0;
    }
}
