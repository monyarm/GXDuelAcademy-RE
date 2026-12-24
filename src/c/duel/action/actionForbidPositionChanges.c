#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionForbidPositionChanges(void) {
    Duelist[ACTION_PLAYER_INDEX()].cannot_change_position = ActionQueue.current.params[0];
    ActionQueue.running = 0;
}
