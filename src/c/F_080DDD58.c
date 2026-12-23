#include "global.h"
#include "structs/TextState.h"
#include "gba/syscall.h"

extern struct
{
    u8 unk_0[0x35C];
    struct
    {
        u16 unk_0;
        u16 checksum;
        u16 data[12];
    } packet;
} UnkRam_03000270;

/* fills the link packet and its checksum */
void F_080DDD58(const void *data) {
    u16 sum = 0;
    u32 i;

    UnkRam_03000270.packet.checksum = 0;
    CpuSet(data, UnkRam_03000270.packet.data, 12);
    for (i = 0; i < 10; i++) sum += ((u16 *)&UnkRam_03000270.packet)[i];
    UnkRam_03000270.packet.checksum = ~sum;
}
