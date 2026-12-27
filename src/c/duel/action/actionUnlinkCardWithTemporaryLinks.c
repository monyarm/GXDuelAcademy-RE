#include "global.h"
#include "game/action.h"

void UnlinkCardWithTemporaryLinks(u32);

void ActionUnlinkCardWithTemporaryLinks(void) {
    UnlinkCardWithTemporaryLinks(ActionQueue.current.params[0]);
    ActionQueue.running = 0;
}
