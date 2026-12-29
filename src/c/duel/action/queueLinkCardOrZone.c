#include "global.h"
#include "game/duel.h"

s32 QueueActionParams3(enum Action, u16, u16, u16); /* extern */

void QueueLinkCardOrZone(s32 player, u16 location, u16 target, u16 kind) {
    s32 action;

    action = 0x4B;
    if (player != 0) {
        action = 0x804B;
    }
    QueueActionParams3(action, location, target, kind);
}
