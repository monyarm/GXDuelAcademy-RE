#include "global.h"
#include "structs/LinkState.h"

/* reads the packets that came in: copies the 16 bytes of data of each whole one to received[player]; returns
   LinkState.packets_checked */
u16 ReceiveLinkPackets(u16 (*received)[8]) {
    u32 zero;

    REG_IME = 0;
    LinkState.packet_read = (u16 *)LinkState.checking;
    LinkState.checking = LinkState.received;
    LinkState.received = (void *)LinkState.packet_read;
    LinkState.scratch = LinkState.has_new_packets;
    LinkState.has_new_packets = 0;
    REG_IME = 1;
    LinkState.packets_checked = 0;
    if (LinkState.scratch) {
        for (LinkState.player = 0; LinkState.player <= 1; LinkState.player++) {
            LinkState.packet_read = LinkState.checking[LinkState.player];
            LinkState.sum = 0;
            for (LinkState.halfword = 0; LinkState.halfword < 10; LinkState.halfword++)
                LinkState.sum += LinkState.packet_read[LinkState.halfword];
            if (LinkState.sum == 0xFFFF) {
                CpuSet(LinkState.packet_read + 2, received[LinkState.player], 8);
                LinkState.packets_checked |= MASK_BIT(LinkState.player);
            } else {
                LinkState.packets_checked |= MASK_BIT(LinkState.player + 4);
            }
            zero = 0;
            CpuSet(&zero, LinkState.packet_read + 2, CPU_SET_FILL | CPU_SET_32BIT | CPU_SET_COUNT(4));
        }
    }
    LinkState.packets_seen |= LinkState.packets_checked;
    return LinkState.packets_checked;
}
