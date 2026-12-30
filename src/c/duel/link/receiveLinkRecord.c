#include "global.h"
#include "gba/syscall.h"
#include "structs/LinkState.h"

u16 UpdateLink(u16 (*received)[8]);

#define PLAYER LinkState.scratch

/* the record of one packet that the player `from` has sent; returns its size in bytes, 0 when none has come. `size` is
   not used */
u16 ReceiveLinkRecord(s32 from, void *data, u32 size) {
    if (from > 1) return 0;
    UpdateLink(LinkState.packets);
    PLAYER = 0;
    LinkState.sum = 0;
    if ((LinkState.status & 15) == 3) {
        for (LinkState.player = 0; LinkState.player < 2; LinkState.player++) {
            switch (LINK_PACKET_KIND(LinkState.packets[PLAYER][0])) {
                case LINK_PACKET_EMPTY:
                    break;
                case LINK_PACKET_LAST:
                    LinkState.transfer_size[PLAYER] = LINK_PACKET_SIZE(LinkState.packets[PLAYER][0]);
                    CpuSet(&LinkState.packets[PLAYER][1],
                           &LinkState.incoming[LinkState.incoming_filled[PLAYER]++][PLAYER]
                                              [LinkState.packet_index[PLAYER] * 6],
                           7);
                    LinkState.packet_index[PLAYER]++;
                    if (PLAYER == from) {
                        LinkState.sum = LinkState.transfer_size[PLAYER];
                        CpuSet(LinkState.incoming[LinkState.incoming_read[PLAYER]++][PLAYER], data,
                               LinkState.sum / 2);
                    }
                    LinkState.incoming_filled[PLAYER] &= 1;
                    LinkState.incoming_read[PLAYER] &= 1;
                    break;
            }
            LinkState.transfer_size[PLAYER] = 0;
            LinkState.packet_index[PLAYER] = 0;
            PLAYER++;
        }
        LinkState.unused_346 = 0;
        return LinkState.sum;
    }
    return 0;
}
