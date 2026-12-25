#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

void SendQueuedLinkRecord(void);

void StoreLinkRecord(const void *record) {
    LoadDataInWordChuncks(SysState.link_queue->records[SysState.link_queue->records_end], record,
                          sizeof(SysState.link_queue->records[0]));
    SysState.link_queue->records_end++;
    SysState.link_queue->records_end &= 63;
    SendQueuedLinkRecord();
}
