#include "global.h"

#include "structs/BattleState.h"

void EvaluateBattle(u32 player, u16 zero_atk) {
    CalculateBattle(&BattleState, player, zero_atk, player);
}
