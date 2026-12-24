#ifndef LINK_QUEUE_H
#define LINK_QUEUE_H

/* the records received over the link cable, in a ring of 64 (F_080DBD08) */
struct LinkQueue
{
    u16 waiting[65][7]; /* records to send (SendQueuedLinkRecord) */
    u16 waiting_count;
    u8 unk_390[0x118];
    u16 next;
    u16 unk_4AA;
    u16 records[64][7];
    u16 unk_82C[6];
    s32 i;
    u16 sent[8]; /* the last record */
};

#endif
