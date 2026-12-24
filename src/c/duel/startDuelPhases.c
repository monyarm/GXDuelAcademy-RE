#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"
#include "structs/Unk19EE0.h"

void FadeOutMusic(void);

/* the first of duel_phase_steps */
s32 StartDuelPhases(void) {
    if (!DUEL_FIELD->select.unk_1E_0) FadeOutMusic();
    switch (DuelState.unk_438_0) {
        case 1:
            DUEL_FIELD->select.turn_player = 0;
            break;
        case 2:
            DUEL_FIELD->select.turn_player = 1;
            break;
    }
    DUEL_FIELD->select.duel_over = 0;
    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) {
        UnkRam_02019EE0.phase_step = 8;
        return 0;
    }
    return 1;
}
