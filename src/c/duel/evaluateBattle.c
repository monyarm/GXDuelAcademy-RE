#include "global.h"

#include "structs/BattleState.h"

void EvaluateBattle(u32 player, u16 zero_atk) {
    F_080205E0(&BattleState, player, zero_atk, player);
}
