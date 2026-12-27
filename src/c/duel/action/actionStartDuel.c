#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

void ForgetCurrentMusic(void);

void ActionStartDuel(void) {
    switch (ActionQueue.step) {
        case 0:
            SetDuelScreenState(DUEL_SCREEN_DUEL, 0);
            ActionQueue.step++;
            break;
        default:
            DUEL_FIELD->select.duel_music_enabled = 1;
            ForgetCurrentMusic();
            ActionQueue.running = 0;
            break;
    }
}
