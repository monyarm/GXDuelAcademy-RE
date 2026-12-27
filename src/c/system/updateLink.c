#include "global.h"
#include "structs/LinkState.h"

u16 ReceiveLinkPackets(u16 (*received)[8]);
void SendLinkSync(void);

/* a frame of the link: connects first, then takes the packets received; returns what ReceiveLinkPackets found, with bit 7
   for the player that leads the link */
u16 UpdateLink(u16 (*received)[8]) {
    u32 result;

    switch (LinkState.step) {
        case 0:
            LinkState.sio.word = *(vu32 *)&REG_SIOCNT;
            if (!LinkState.sio.multi.connected || LinkState.sio.multi.busy) break;
            if (!LinkState.sio.multi.is_child && LinkState.position == 12) {
                REG_IME = 0;
                REG_IE &= ~IE_SERIAL;
                REG_IE |= IE_TIMER3;
                REG_IME = 1;
                ((struct SioMulti *)&REG_SIOCNT)->irq = 0;
                REG_IF = IE_SERIAL | IE_TIMER3;
                *(vu32 *)&REG_TM3CNT_L = 0xB1FC;
                LinkState.leader = 8;
                LinkState.sync_enabled = 1;
            }
            if (!LinkState.packet.data[0]) LinkState.packet.data[0] = LINK_PACKET_EMPTY;
            LinkState.step = 1;
            /* fall through */
        case 1:
            LinkState.status = ReceiveLinkPackets(received);
            if ((LinkState.status & 3) == 0 && LinkState.leader == 8) SendLinkSync();
            break;
    }
    result = LinkState.status;
    if (LinkState.leader == 8) result |= 0x80;
    LinkState.status = result;
    return LinkState.status;
}
