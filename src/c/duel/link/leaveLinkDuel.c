#include "global.h"
#include "structs/SysState.h"

void EndDuelLink(void);

void LeaveLinkDuel(void) {
    EndDuelLink();
    SysState.duel_linked = 0;
}
