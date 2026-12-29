#include "global.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"

void QueueUnlinkCard(s32 player, u16 location) {
    QueueActionParam(PLAYER_ACTION(player, ACTION_UNLINK_CARD), location);
}
