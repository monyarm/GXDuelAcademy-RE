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
                    SetDuelScreenState(DUEL_SCREEN_WIN, 0);
                    break;
                case 2:
                    SetDuelScreenState(DUEL_SCREEN_LOSE, 0);
                    break;
                case 3:
                    SetDuelScreenState(DUEL_SCREEN_DRAW, 0);
                    break;
                case 4:
                    SetDuelScreenState(DUEL_SCREEN_RESULT_PLAYER_1, 0);
                    break;
                case 5:
                    SetDuelScreenState(DUEL_SCREEN_RESULT_PLAYER_0, 0);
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
