#include "global.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"

s32 QueueActionParams3(u32 action, u16, u16, u16); /* extern */

void QueueLinkCardOrZone(s32 player, u16 location, u16 target, u16 kind) {
    QueueActionParams3(PLAYER_ACTION(player, ACTION_LINK_CARD_OR_ZONE), location, target, kind);
}
