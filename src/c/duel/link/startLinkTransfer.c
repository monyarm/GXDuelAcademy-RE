#include "global.h"
#include "structs/LinkState.h"

void FillLinkPacket(u16 *packet);

u32 StartLinkTransfer(const void *src, s32 size) {
    u32 player = LinkState.sio.multi.is_child;

    if (LinkState.transfer_size[player] != 0) return 0;
    if ((u32)(size - 1) <= 255) {
        LinkState.packet_count[player] = (size + 16) / 16;
        LinkState.transfer_size[player] = size + 1;
        LinkState.packet_index[player] = 0;
        if (size <= 14) LinkState.outgoing_header = size | LINK_PACKET_LAST;
        else LinkState.outgoing_header = size | LINK_PACKET_FIRST;
        CpuSet(src, LinkState.outgoing, CPU_SET_COUNT(size / 2));
        FillLinkPacket(&LinkState.outgoing_header);
    }
    return 1;
}
