#include "global.h"

#include "structs/BattleState.h"

void EvaluateBattle(u32 a0, u16 a1) {
    F_080205E0(&BattleState, a0, a1, a0);
}
