#include "global.h"
#include "structs/DuelField.h"

u32 IsBattleInvalid(void);

s32 RewindBattleIfInvalid(void) {
    if (IsBattleInvalid()) {
        DUEL_FIELD->select.phase_step = BATTLE_PHASE_CHOOSE_ATTACKER;
        DUEL_FIELD->select.phase_substep = 20;
        return 1;
    }
    return 0;
}
