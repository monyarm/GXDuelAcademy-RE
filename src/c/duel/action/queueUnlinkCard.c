#include "global.h"

s32 QueueActionParam(s32, u16); /* extern */

void QueueUnlinkCard(s32 player, u16 location) {
    s32 action;

    action = 0x4C;
    if (player != 0) {
        action = 0x804C;
    }
    QueueActionParam(action, location);
}
