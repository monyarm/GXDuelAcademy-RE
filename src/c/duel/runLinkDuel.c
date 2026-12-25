#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

extern const StepFunc link_duel_steps[];
void LeaveLinkDuel(void);

/* 1 when it is over */
s32 RunLinkDuel(void) {
    if (link_duel_steps[SysState.duel_step] != NULL) {
        if (link_duel_steps[SysState.duel_step]()) {
            SysState.duel_step++;
            SysState.duel_substep = 0;
        }
        if (DUEL_FIELD->select.link_lost && SysState.duel_step != 0 && SysState.duel_step <= 2u) {
            SysState.duel_step = 4;
            SysState.duel_substep = 0;
        }
        return 0;
    }
    LeaveLinkDuel();
    return 1;
}
