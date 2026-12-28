#include "global.h"
#include "structs/CopyQueue.h"
#include "gba/dma.h"
#include "structs/SysState.h"

/* does the queued copies in turn; those that ask for it only during the vertical blank */
void RunQueuedCopies(void) {
    struct CopyQueue *queue = SysState.copy_queue;

    if (queue != NULL) {
        struct QueuedCopy *copy = &queue->copies[queue->current];

        while (copy->size != 0 && (!(*copy->status & COPY_IN_VBLANK) || REG_VCOUNT >= 160)) {
            switch (*copy->status & COPY_WAY_MASK) {
                case COPY_BY_CPU_SET:
                default:
                    if (*copy->status & COPY_WORDS)
                        CpuSet(copy->src, copy->dst, CPU_SET_COUNT(copy->size / 4) | CPU_SET_32BIT);
                    else CpuSet(copy->src, copy->dst, CPU_SET_COUNT(copy->size / 2));
                    break;
                case COPY_BY_CPU_FAST_SET:
                    CpuFastSet(copy->src, copy->dst, CPU_SET_COUNT(copy->size / 4));
                    break;
                case COPY_BY_DMA3:
                    if (*copy->status & COPY_WORDS)
                        DmaCopy32(3, copy->src, copy->dst, copy->size) else DmaCopy16(3, copy->src, copy->dst,
                                                                                      copy->size) DmaWait(3);
                    break;
                case COPY_BY_DMA0:
                    if (*copy->status & COPY_WORDS)
                        DmaCopy32(0, copy->src, copy->dst, copy->size) else DmaCopy16(0, copy->src, copy->dst,
                                                                                      copy->size) DmaWait(0);
                    break;
            }
            *copy->status |= COPY_DONE;
            copy->src = NULL;
            copy->dst = NULL;
            copy->size = 0;
            copy->status = NULL;
            queue->current++;
            copy = &queue->copies[queue->current];
        }
    }
}
