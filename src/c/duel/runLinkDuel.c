#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

extern const StepFunc link_duel_steps[];
void F_08029430(void);

/* runs a duel over the link cable; 1 when it is over */
s32 RunLinkDuel(void) {
    if (link_duel_steps[SysState.duel_step] != NULL) {
        if (link_duel_steps[SysState.duel_step]()) {
            SysState.duel_step++;
            SysState.duel_substep = 0;
        }
        if (DUEL_FIELD->select.unk_20_0 && SysState.duel_step != 0 && SysState.duel_step <= 2u) {
            SysState.duel_step = 4;
            SysState.duel_substep = 0;
        }
        return 0;
    }
    F_08029430();
    return 1;
}
