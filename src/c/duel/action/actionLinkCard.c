#include "global.h"
#include "game/action.h"

void ActionLinkCard(void) {
    u32 player = ACTION_PLAYER();
    u32 location = ActionQueue.current.params[0];
    u32 linked = ActionQueue.current.params[1];
    u32 kind = ActionQueue.current.params[2];
    LinkCard(player, kind, location, linked);
    ActionQueue.running = 0;
}
