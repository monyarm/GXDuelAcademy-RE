#include "global.h"
#include "structs/LinkState.h"
#include "structs/TextState.h"
#include "gba/syscall.h"

/* fills the link packet and its checksum */
void F_080DDD58(const void *data) {
    u16 sum = 0;
    u32 i;

    LinkState.packet.checksum = 0;
    CpuSet(data, LinkState.packet.data, 12);
    for (i = 0; i < 10; i++) sum += ((u16 *)&LinkState.packet)[i];
    LinkState.packet.checksum = ~sum;
}
