#ifndef COPY_QUEUE_H
#define COPY_QUEUE_H

/* how a queued copy is done; it goes with the copy in the halfword its `status` points at */
enum CopyFlag
{
    COPY_DONE = 1, /* set once it is */
    COPY_IN_VBLANK = 2,
    COPY_BY_CPU_SET = 0,
    COPY_BY_CPU_FAST_SET = 0x10,
    COPY_BY_DMA3 = 0x20,
    COPY_BY_DMA0 = 0x30,
    COPY_WORDS = 0x40, /* not halfwords */
};
#define COPY_WAY_MASK 0x30

struct QueuedCopy
{
    const void *src;
    void *dst;
    u32 size; /* 0: a free place */
    u16 *status;
};

/* what SysState.copy_queue points at: a ring of copies to do (QueueCopy, RunQueuedCopies) */
struct CopyQueue
{
    u16 current;
    u16 unused_2;
    struct QueuedCopy copies[8];
};
ASSERT_SIZE(CopyQueue, 0x84);

#endif
