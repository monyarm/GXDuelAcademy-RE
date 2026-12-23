#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

void StopMusic(void);

/* the duel ends; the parameter goes to TargetSelect.unk_1F_5 */
void ActionEndDuel(void) {
    switch (ActionQueue.step) {
        case 0:
            StopMusic();
            switch (ActionQueue.current.params[0]) {
                case 1:
                    SetDuelScreenState(11, 0);
                    break;
                case 2:
                    SetDuelScreenState(12, 0);
                    break;
                case 3:
                    SetDuelScreenState(13, 0);
                    break;
                case 4:
                    SetDuelScreenState(14, 0);
                    break;
                case 5:
                    SetDuelScreenState(15, 0);
                    break;
            }
            ActionQueue.step++;
            break;
        default:
            DUEL_FIELD->select.unk_1F_5 = ActionQueue.current.params[0];
            ActionQueue.running = 0;
            break;
    }
}
