#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 ShowPhaseName(u32 phase);

void RunBattlePhaseScreen(void) {
    if (ShowPhaseName(DUEL_FIELD->select.phase)) DuelState.screen_running = 0;
}
