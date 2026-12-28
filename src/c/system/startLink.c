#include "global.h"
#include "structs/LinkState.h"

void LinkSerialInterrupt(void);

/* starts the link; the arguments are the places of the serial and timer 3 interrupt handlers */
void StartLink(u32 *serial_handler, u32 *timer_handler) {
    u8 i;
    u32 zero;

    REG_IME = 0;
    REG_IE &= ~(IE_SERIAL | IE_TIMER3);
    REG_IME = 1;
    zero = 0;
    CpuSet(&zero, &LinkState, CPU_SET_FILL | CPU_SET_32BIT | CPU_SET_COUNT(sizeof(LinkState) / 4));
    LinkState.receiving = LinkState.buffers[0];
    LinkState.received = LinkState.buffers[1];
    LinkState.checking = LinkState.buffers[2];
    for (i = 0; i < 2; i++) {
        LinkState.unused_348[i] |= 0xFF;
        LinkState.incoming_read[i] = 0;
        LinkState.incoming_filled[i] = 0;
    }
    LinkState.unused_346 = 0;
    REG_RCNT = RCNT_MODE_JOYBUS;
    REG_SIOCNT = SIOCNT_MODE_32BIT;
    REG_SIOCNT = 0;
    REG_SIOCNT = SIOCNT_MULTI_115200;
    REG_SIOCNT |= SIOCNT_MODE_MULTI;
    REG_RCNT = RCNT_MODE_NORMAL;
    LinkState.position = 12;
    LinkState.packet.data[0] = LINK_PACKET_EMPTY;
    LinkState.serial_handler = serial_handler;
    LinkState.timer_handler = timer_handler;
    REG_IME = 0;
    REG_IE |= IE_SERIAL;
    *serial_handler = (u32)LinkSerialInterrupt;
    *timer_handler = (u32)LinkSerialInterrupt;
    REG_SIOCNT |= SIOCNT_IRQ;
    REG_IME = 1;
    LinkState.sio.word = *(vu32 *)&REG_SIOCNT;
    if (!LinkState.sio.multi.is_child) {
        REG_IME = 0;
        REG_IE |= IE_TIMER3;
        REG_IME = 1;
    }
}
