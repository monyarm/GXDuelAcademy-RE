#include "global.h"
#include "game/action.h"

void ActionLinkEquip(void) {
    LinkCard(ACTION_PLAYER(), 1, ActionQueue.current.params[0], ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
