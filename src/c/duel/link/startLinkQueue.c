#include "global.h"
#include "game/irq.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

void EndLink(void);
void StartLink(u32 *serial_handler, u32 *timer_handler);
void LinkTimerInterrupt(void);

/* opens the link and exchanges records at a steady pace: `handler` runs after each, `frame_callback` once a frame */
void StartLinkQueue(struct LinkQueue *queue, void (*handler)(void), void (*frame_callback)(void)) {
    if (queue) SysState.link_queue = queue;
    EndLink();
    FastClearMemory(SysState.link_queue, sizeof(*SysState.link_queue));
    StartLink(&IrqHandlerTable[IRQ_SERIAL], &IrqHandlerTable[IRQ_TIMER3]);
    SysState.link_queue->received_number = 15;
    SysState.link_queue->handler = handler;
    SysState.frame_callback = frame_callback;
    SysState.vblank_callback_2 = 0;
    IrqHandlerTable[IRQ_TIMER2] = (u32)LinkTimerInterrupt;
    REG_IME = 0;
    REG_IE |= IE_TIMER2;
    REG_IME = 1;
    LINK_TIMER_START();
}
