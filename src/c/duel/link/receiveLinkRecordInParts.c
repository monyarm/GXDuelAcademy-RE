#include "global.h"
#include "structs/LinkState.h"

u16 UpdateLink(u16 (*received)[8]);
void FillLinkPacket(const void *data);

#define SEND_NEXT_PACKET()                                                                                 \
    if (i == LINK_ID) {                                                                                    \
        if (LinkState.packet_index[i] == 0) packet[0] = LinkState.transfer_size[i] | LINK_PACKET_FIRST;    \
        else if (LinkState.packet_index[i] == LinkState.packet_count[i] - 1) packet[0] = LINK_PACKET_LAST; \
        else packet[0] = LINK_PACKET_MIDDLE;                                                               \
        CpuSet(&(&LinkState.outgoing_header)[LinkState.packet_index[i] * 8], &packet[1], 7);               \
        FillLinkPacket(packet);                                                                            \
    }

/* the record of a player, which takes several packets of 14 bytes; answers each and returns the size once it is whole.
   Nothing calls it: it puts the packets 7 records apart in `incoming`, not 7 halfwords */
s32 ReceiveLinkRecordInParts(u32 from, void *data) {
    u16 received[2][8];
    u16 packet[8];
    u16 status;
    u8 n;
    u8 bit = 1;
    u8 i = 0;
    s32 size = 0;

    status = UpdateLink(received);
    if (status & 0x30) {
        packet[0] = LINK_PACKET_RESEND;
        FillLinkPacket(packet);
    } else if (status & 15) {
        for (n = 0; n < 2; n++) {
            if (status & 15 & bit) {
                switch (LINK_PACKET_KIND(received[i][0])) {
                    case LINK_PACKET_EMPTY:
                        break;
                    case LINK_PACKET_FIRST:
                        LinkState.transfer_size[i] = LINK_PACKET_SIZE(received[i][0]);
                        LinkState.packet_count[i] = (LinkState.transfer_size[i] + 16) / 16;
                        LinkState.transfer_size[i] += LinkState.packet_count[i];
                        LinkState.packet_index[i] = 0;
                    case LINK_PACKET_MIDDLE:
                        CpuSet(&received[i][1], &LinkState.incoming[i][LinkState.packet_index[i] * 7], 7);
                        LinkState.packet_index[i]++;
                        SEND_NEXT_PACKET();
                        LinkState.packet_index[i]++;
                        break;
                    case LINK_PACKET_LAST:
                        if (LinkState.packet_count[i] == 0)
                            LinkState.transfer_size[i] = LINK_PACKET_SIZE(received[i][0]);
                        if (i == LINK_ID) LinkState.packet.data[0] = LINK_PACKET_EMPTY;
                        CpuSet(&received[i][1], &LinkState.incoming[i][LinkState.packet_index[i] * 7], 7);
                        LinkState.packet_index[i]++;
                        break;
                    case LINK_PACKET_RESEND:
                        LinkState.packet_index[i]--;
                        SEND_NEXT_PACKET();
                        break;
                }
                if (LinkState.packet_index[i] * 15 >= LinkState.transfer_size[i]) {
                    if (i == from) {
                        size = LinkState.transfer_size[i];
                        CpuSet(LinkState.incoming[i], data, (u32)size / 2);
                    }
                    LinkState.transfer_size[i] = 0;
                    LinkState.packet_index[i] = 0;
                }
            }
            bit <<= 1;
            i++;
        }
    }
    if (size != 0) return size;
    return 0;
}

s32 ReceiveShortLinkRecord(s32 from, void *data) {
    u16 received[2][8];
    u16 size;
    u16 status;

    REG_SIOCNT;
    size = 0;
    status = UpdateLink(received);
    if ((status & 15) >> from & 1) {
        switch (LINK_PACKET_KIND(received[from][0])) {
            case LINK_PACKET_EMPTY:
                break;
            case LINK_PACKET_LAST:
                CpuSet(&received[from][1], LinkState.incoming[0][from], 7);
                size = LINK_PACKET_SIZE(LinkState.incoming[0][from][0]);
                CpuSet(LinkState.incoming[0][from], data, size / 2);
                break;
        }
        LinkState.transfer_size[from] = 0;
        LinkState.packet_index[from] = 0;
        return size;
    }
    return 0;
}
