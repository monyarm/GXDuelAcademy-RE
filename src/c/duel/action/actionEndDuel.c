#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void StopMusic(void);

/* the parameter is an enum DuelResult */
void ActionEndDuel(void) {
    switch (ActionQueue.step) {
        case 0:
            StopMusic();
            switch (ActionQueue.current.params[0]) {
                case DUEL_WON:
                    SetDuelScreenState(DUEL_SCREEN_WIN, 0);
                    break;
                case DUEL_LOST:
                    SetDuelScreenState(DUEL_SCREEN_LOSE, 0);
                    break;
                case DUEL_DRAWN:
                    SetDuelScreenState(DUEL_SCREEN_DRAW, 0);
                    break;
                case DUEL_TIMED_WON:
                    SetDuelScreenState(DUEL_SCREEN_TIMED_WON, 0);
                    break;
                case DUEL_TIMED_LOST:
                    SetDuelScreenState(DUEL_SCREEN_TIMED_LOST, 0);
                    break;
            }
            ActionQueue.step++;
            break;
        default:
            DUEL_FIELD->select.duel_result = ActionQueue.current.params[0];
            ActionQueue.running = 0;
            break;
    }
}
