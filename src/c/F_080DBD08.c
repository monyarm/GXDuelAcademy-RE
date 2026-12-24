#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

void SendQueuedLinkRecord(void);

void F_080DBD08(const void *record) {
    LoadDataInWordChuncks(SysState.link_queue->records[SysState.link_queue->next], record,
                          sizeof(SysState.link_queue->records[0]));
    SysState.link_queue->next++;
    SysState.link_queue->next &= 63;
    SendQueuedLinkRecord();
}
