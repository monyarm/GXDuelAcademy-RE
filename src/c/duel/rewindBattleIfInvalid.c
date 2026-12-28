#include "global.h"
#include "structs/DuelField.h"

u32 IsBattleInvalid(void);

s32 RewindBattleIfInvalid(void) {
    if (IsBattleInvalid()) {
        DUEL_FIELD->select.phase_step = 1;
        DUEL_FIELD->select.phase_substep = 20;
        return 1;
    }
    return 0;
}
