#include "global.h"
#include "structs/LinkState.h"

void EndLink(void) {
    REG_IME = 0;
    REG_IE &= ~(IE_SERIAL | IE_TIMER3);
    *LinkState.timer_handler = 0;
    *LinkState.serial_handler = 0;
    REG_IME = 1;
    REG_SIOCNT = SIOCNT_MODE_MULTI;
    REG_IF = IE_SERIAL | IE_TIMER3;
}
