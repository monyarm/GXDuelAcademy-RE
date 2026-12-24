#include "global.h"
#include "structs/LinkState.h"

u16 ReceiveLinkPackets(void *received);
void F_080DDA44(void);

/* a frame of the link: connects first, then takes the packets received; returns what ReceiveLinkPackets found, with bit 7
   for the player that leads the link */
u16 UpdateLink(void *received) {
    u32 result;

    switch (LinkState.unk_33F) {
        case 0:
            LinkState.sio.word = *(vu32 *)&REG_SIOCNT;
            if (!LinkState.sio.multi.connected || LinkState.sio.multi.busy) break;
            if (!LinkState.sio.multi.is_child && LinkState.unk_34C == 12) {
                REG_IME = 0;
                REG_IE &= ~IE_SERIAL;
                REG_IE |= IE_TIMER3;
                REG_IME = 1;
                ((struct SioMulti *)&REG_SIOCNT)->irq = 0;
                REG_IF = IE_SERIAL | IE_TIMER3;
                *(vu32 *)&REG_TM3CNT_L = 0xB1FC;
                LinkState.unk_33E = 8;
                LinkState.unk_344 = 1;
            }
            if (!LinkState.packet.data[0]) LinkState.packet.data[0] = 0x1000;
            LinkState.unk_33F = 1;
            /* fall through */
        case 1:
            LinkState.unk_434 = ReceiveLinkPackets(received);
            if ((LinkState.unk_434 & 3) == 0 && LinkState.unk_33E == 8) F_080DDA44();
            break;
    }
    result = LinkState.unk_434;
    if (LinkState.unk_33E == 8) result |= 0x80;
    LinkState.unk_434 = result;
    return LinkState.unk_434;
}
