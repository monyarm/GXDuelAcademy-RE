#include "global.h"
#include "structs/SysState.h"

s32 Mod(s32, s32);

/* puts a copy into the first free place after the current one; 0 if the ring is full */
s32 QueueCopy(const void *src, void *dst, u32 size, u16 *status) {
    struct CopyQueue *queue = SysState.copy_queue;

    if (queue != NULL) {
        s32 i;

        for (i = queue->current + 1; i < queue->current + 8; i++) {
            struct QueuedCopy *copy = &queue->copies[Mod(i, 8)];

            if (copy->size == 0) {
                copy->src = src;
                copy->dst = dst;
                copy->size = size;
                copy->status = status;
                return 1;
            }
        }
        return 0;
    }
}
