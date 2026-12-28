#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

/* with a first parameter: skip that player's next draws, the second parameter many; without: the turn
   player skipped one */
void ActionSkipDraw(void) {
    if (ActionQueue.current.params[0]) {
        if (Duelist[ACTION_PLAYER_INDEX()].draw_skips < ActionQueue.current.params[1])
            Duelist[ACTION_PLAYER_INDEX()].draw_skips = ActionQueue.current.params[1];
    } else {
        if (Duelist[DUEL_FIELD->select.turn_player].draw_skips)
            Duelist[DUEL_FIELD->select.turn_player].draw_skips--;
        Duelist[DUEL_FIELD->select.turn_player].hino_kagu_tsuchi_active = 0;
        Duelist[DUEL_FIELD->select.turn_player].drop_off_active = 0;
    }
    ActionQueue.running = 0;
}
