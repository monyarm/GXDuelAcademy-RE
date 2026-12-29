#include "global.h"
#include "game/duel.h"
#include "game/action.h"

void ActionLinkEquip(void) {
    LinkCard(ACTION_PLAYER(), CARD_LINK_EQUIP, ActionQueue.current.params[0], ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
