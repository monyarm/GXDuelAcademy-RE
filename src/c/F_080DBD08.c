#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

void F_080DBC70(void);

void F_080DBD08(const void *record) {
    LoadDataInWordChuncks(SysState.link_queue->records[SysState.link_queue->next], record,
                          sizeof(SysState.link_queue->records[0]));
    SysState.link_queue->next++;
    SysState.link_queue->next &= 63;
    F_080DBC70();
}
