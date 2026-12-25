#include "global.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);

void StartCopyQueue(struct CopyQueue *queue) {
    SysState.copy_queue = queue;
    CallsFastClearMemory(queue, sizeof(struct CopyQueue));
}
