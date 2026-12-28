#include "global.h"
#include "game/duel.h"

void QueueUnlinkCardWithTemporaryLinks(u16 location) {
    QueueActionParam(ACTION_UNLINK_CARD_WITH_TEMPORARY_LINKS, location);
}
