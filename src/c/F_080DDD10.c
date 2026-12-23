#include "global.h"
#include "structs/LinkState.h"

void F_080DDD10(void) {
    REG_IME = 0;
    REG_IE &= ~(IE_SERIAL | IE_TIMER3);
    *LinkState.unk_4 = 0;
    *LinkState.unk_0 = 0;
    REG_IME = 1;
    REG_SIOCNT = 0x2000;
    REG_IF = IE_SERIAL | IE_TIMER3;
}
