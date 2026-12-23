#ifndef LINK_QUEUE_H
#define LINK_QUEUE_H

/* the records received over the link cable, in a ring of 64 (F_080DBD08) */
struct LinkQueue
{
    u8 unk_0[0x4A8];
    u16 next;
    u16 unk_4AA;
    u16 records[64][7];
};

#endif
