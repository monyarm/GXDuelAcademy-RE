#include "global.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

/* whether the packet that starts at a record of the queue has come in completely: its last record follows */
u32 IsLinkPacketComplete(s32 first) {
    u32 size = (u8)SysState.link_queue->records[first][0] + 6;
    u16 last = (u8)size | 0xB000;
    s32 i;

    for (i = 0; i < size / 6 + 3; i++) {
        s32 place = (first + i) % 64;

        if ((SysState.link_queue->records[place][0] & 0xF0FF) == last) return 1;
    }
    return 0;
}
