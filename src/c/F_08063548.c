#include "global.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

u16 RunBattleSteps(u32 player);

u32 F_08063548(u32 player) {
    switch (DUEL_FIELD->select.phase_substep) {
        case 0:
            BattleState.attack_negated = 0;
            DUEL_FIELD->select.phase_substep++;
    }
    return RunBattleSteps(player);
}
