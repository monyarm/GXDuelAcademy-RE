#include "global.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

extern const u16 empty_link_record[];
u16 SendLinkRecord(const void *record);

#define QUEUE SysState.link_queue

/* sends the first waiting record, or an empty one */
void SendQueuedLinkRecord(void) {
    if (QUEUE->waiting_count != 0 && SendLinkRecord(QUEUE->waiting[0])) {
        QUEUE->waiting_count--;
        for (QUEUE->i = 0; QUEUE->i < QUEUE->waiting_count; QUEUE->i++)
            LoadDataInWordChuncks(QUEUE->waiting[QUEUE->i], QUEUE->waiting[QUEUE->i + 1],
                                  sizeof(QUEUE->waiting[0]));
    } else {
        SendLinkRecord(empty_link_record);
    }
}
