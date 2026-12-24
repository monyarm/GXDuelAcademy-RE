#ifndef EVENT_QUEUE_H
#define EVENT_QUEUE_H

/* what SysState.unk_1C4 points at: a ring of 8 records, a free one has unk_8 0 (QueueMapRecord) */
struct EventQueue
{
    u16 current;
    u16 unk_2;
    struct
    {
        u32 unk_0;
        u32 unk_4;
        u32 unk_8;
        u32 unk_C;
    } records[8];
};

#endif
