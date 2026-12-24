#include "global.h"
#include "game/action.h"

/* link a card with kind 2, or undo it */
void ActionLinkEquipCard(void) {
    u32 player = ACTION_PLAYER();
    u32 location = ActionQueue.current.params[0];
    u32 linked = ActionQueue.current.params[1];
    if (ActionQueue.current.params[2]) LinkCard(player, 2, location, linked);
    else UnlinkCard(location);
    ActionQueue.running = 0;
}
