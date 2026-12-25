#include "global.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

s32 ExchangeLinkRecords(void);

void LinkTimerInterrupt(void) {
    ExchangeLinkRecords();
    if (SysState.link_queue->handler) SysState.link_queue->handler();
    LINK_TIMER_START();
}
