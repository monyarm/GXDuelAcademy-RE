#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

/* actions 21, 22, 23, 25 and 26: go to a phase and announce it */
void ActionEnterPhase(u32 phase) {
    u32 shown;
    switch (ActionQueue.step) {
        case 0:
            DUEL_FIELD->select.phase = phase;
            shown = (u16)phase;
            if (ActionQueue.current.id & ACTION_PLAYER_1) shown |= 0x10000;
            SetDuelScreenState(DUEL_SCREEN_PHASE, shown);
            ActionQueue.step++;
            break;
        default:
            RefreshAllCardStats();
            ActionQueue.running = 0;
            break;
    }
}
