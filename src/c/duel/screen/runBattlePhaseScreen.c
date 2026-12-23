#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 F_0808D060(u32 phase);

void RunBattlePhaseScreen(void) {
    if (F_0808D060(DUEL_FIELD->select.phase)) DuelState.screen_running = 0;
}
