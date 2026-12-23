#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

void F_080E6DE0(void);

void ActionStartDuel(void) {
    switch (ActionQueue.step) {
        case 0:
            SetDuelScreenState(DUEL_SCREEN_DUEL, 0);
            ActionQueue.step++;
            break;
        default:
            DUEL_FIELD->select.unk_1E_0 = 1;
            F_080E6DE0();
            ActionQueue.running = 0;
            break;
    }
}
