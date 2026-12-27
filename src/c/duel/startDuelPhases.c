#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

void FadeOutMusic(void);

/* the first of duel_phase_steps */
s32 StartDuelPhases(void) {
    if (!DUEL_FIELD->select.duel_music_enabled) FadeOutMusic();
    switch (DuelState.starting_player) {
        case 1:
            DUEL_FIELD->select.turn_player = 0;
            break;
        case 2:
            DUEL_FIELD->select.turn_player = 1;
            break;
    }
    DUEL_FIELD->select.duel_over = 0;
    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) {
        DuelProgress.phase_step = DUEL_STEP_OPPONENT_TURN;
        return 0;
    }
    return 1;
}
