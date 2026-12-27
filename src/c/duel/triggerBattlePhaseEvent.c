#include "global.h"
#include "structs/Duelist.h"

void TriggerCardEffectEvent(u32 player, u32, u32);

s32 TriggerBattlePhaseEvent(s32 player) {
    TriggerCardEffectEvent(1 - player, 4, 0);
    Duelist[player].battle_phase_used = 1;
    return 1;
}
