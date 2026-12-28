#include "global.h"
#include "structs/DuelField.h"

u32 F_08061D10(void);

s32 RewindBattleIfInvalid(void) {
    if (F_08061D10()) {
        DUEL_FIELD->select.phase_step = 1;
        DUEL_FIELD->select.phase_substep = 20;
        return 1;
    }
    return 0;
}
