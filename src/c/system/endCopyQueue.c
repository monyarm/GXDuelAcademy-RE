#include "global.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);

void EndCopyQueue(void) {
    if (SysState.copy_queue != NULL) {
        CallsFastClearMemory(SysState.copy_queue, sizeof(struct CopyQueue));
        SysState.copy_queue = NULL;
    }
}
