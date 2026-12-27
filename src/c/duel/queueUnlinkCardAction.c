#include "global.h"
#include "game/duel.h"

void QueueUnlinkCardAction(u16 a0) {
    QueueActionParam(ACTION_UNLINK_CARD, a0);
}
