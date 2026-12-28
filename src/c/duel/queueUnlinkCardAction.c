#include "global.h"
#include "game/duel.h"

void QueueUnlinkCardAction(u16 location) {
    QueueActionParam(ACTION_UNLINK_CARD, location);
}
