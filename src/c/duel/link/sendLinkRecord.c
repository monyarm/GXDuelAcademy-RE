#include "global.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

#define QUEUE SysState.link_queue

s32 StartLinkTransfer(const void *src, s32 size);

static inline s32 StartSending(void) {
    return StartLinkTransfer(QUEUE->sending, sizeof(QUEUE->last_sent));
}

/* returns whether the record is on its way, numbered; it is kept for the other side to ask for again */
s32 SendLinkRecord(const void *record) {
    LoadDataInWordChuncks(QUEUE->sending, record, sizeof(QUEUE->last_sent));
    SET_LINK_RECORD_NUMBER(QUEUE->sending, QUEUE->sent_number);
    if (!StartSending()) return 0;
    LoadDataInWordChuncks(QUEUE->last_sent, QUEUE->sending, sizeof(QUEUE->last_sent));
    QUEUE->sent_number++;
    QUEUE->sent_number &= 15;
    return 1;
}
